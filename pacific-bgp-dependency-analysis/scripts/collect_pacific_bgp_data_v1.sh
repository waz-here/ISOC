
#!/usr/bin/env bash

# ==============================================================================
# Script Name: collect_pacific_bgp_data.sh
# Author:      waz-here
# Created:     2026-12-08
# Updated:     2026-12-08
# Version:     1.0.0
# Platform:    Ubuntu 24.04 LTS
#
# Purpose:
#   Collect publicly available BGP neighbour and announced prefix data for
#   selected Pacific telecommunications operators and international transit
#   providers using the RIPEstat Data API.
#
#   The data supports research into the potential impact of the US Bureau
#   of Industry and Security (BIS) Final Determination against RETN
#   (AS9002), Case No. ICTS-2025-006.
#
#   The collected data can be used to establish a routing baseline and
#   investigate changes in international connectivity, upstream provider
#   relationships and routing diversity across the Pacific.
#
# Dependencies:
#   bash, curl, jq
#
# Installation:
#   sudo apt update
#   sudo apt install -y curl jq
#
# Usage:
#   chmod +x collect_pacific_bgp_data.sh
#   ./collect_pacific_bgp_data.sh
#
# Output:
#   Raw JSON files stored in a UTC timestamped directory.
#
# Data Source:
#   https://stat.ripe.net/docs/data-api/
#
# References:
#   https://peercortex.org/
#   https://bgp.he.net/
#   https://www.peeringdb.com/
#   https://ris.ripe.net/
#   https://www.routeviews.org/
#
# Change History:
# ------------------------------------------------------------------------------
# Date         Version   Author          Description
# ------------------------------------------------------------------------------
# 2026-12-08   1.0.0     waz-here    Initial documented release.
#
# ==============================================================================


# ------------------------------------------------------------------------------
# Configuration
# ------------------------------------------------------------------------------

BASE_DIR="retn-pacific-research"
TIMESTAMP=$(date -u +%Y%m%dT%H%M%SZ)
OUTPUT_DIR="${BASE_DIR}/${TIMESTAMP}"

API_URL="https://stat.ripe.net/data"
REQUEST_DELAY=2

mkdir -p "$OUTPUT_DIR"


# ------------------------------------------------------------------------------
# Autonomous System Numbers (ASNs)
#
# Networks are grouped by organisation or geographic region.
# Additional ASNs can be added as the scope of the research expands.
#
# Organisation names are descriptive labels. They may differ from the
# registered organisation names maintained by the relevant RIR.
# ------------------------------------------------------------------------------

ASNS=(

    # --------------------------------------------------------------------------
    # Primary research subject
    # --------------------------------------------------------------------------

    9002       # RETN                         - United Kingdom


    # --------------------------------------------------------------------------
    # Australian telecommunications and transit providers
    # --------------------------------------------------------------------------

    1221       # Telstra                      - Australia
    4637       # Telstra Global               - International
    4826       # Vocus                        - Australia
    7474       # Optus                        - Australia
    7492       # Nexon Global Backbone        - Australia
    137409     # GSL Networks                 - Australia


    # --------------------------------------------------------------------------
    # Digicel Pacific
    # --------------------------------------------------------------------------

    132528     # Digicel Australia            - Australia
    45355      # Digicel Fiji                 - Fiji
    38800      # Digicel Samoa                - Samoa
    38198      # Digicel Tonga                - Tonga
    132429     # Digicel Vanuatu              - Vanuatu
    140504     # Digicel Nauru                - Nauru
    58460      # Digicel PNG                  - Papua New Guinea
    152655     # Digicel PNG                  - Papua New Guinea


    # --------------------------------------------------------------------------
    # Vodafone Pacific
    # --------------------------------------------------------------------------

    38442      # Vodafone Fiji                - Fiji
    17993      # Vodafone Samoa               - Samoa
    9249       # Vodafone Vanuatu             - Vanuatu
    134783     # Vodafone Kiribati            - Kiribati
    10131      # Vodafone Cook Islands        - Cook Islands
    139898     # Vodafone PNG / Digitec       - Papua New Guinea


    # --------------------------------------------------------------------------
    # ATH Group and associated telecommunications networks
    # --------------------------------------------------------------------------

    9241       # FINTEL                       - Fiji
    45349      # Telecom Fiji                 - Fiji
    4638       # Telecom Fiji                 - Fiji


    # --------------------------------------------------------------------------
    # Other Pacific telecommunications operators
    # --------------------------------------------------------------------------

    17828      # PNG DataCo                   - Papua New Guinea
    136587     # PNG DataCo                   - Papua New Guinea
    23917      # Tuvalu Telecommunications   - Tuvalu
    38201      # Tonga Communications        - Tonga
    154100     # BNL Tarawa                   - Kiribati
    38227      # Computer Services Limited    - Samoa
    55885      # No. 1 Commercial Centre     - Niue


    # --------------------------------------------------------------------------
    # New Zealand telecommunications providers
    # --------------------------------------------------------------------------

    4648       # Spark New Zealand            - New Zealand
    45177      # Devoli                       - New Zealand
    9790       # 2degrees                     - New Zealand


    # --------------------------------------------------------------------------
    # International transit providers
    # --------------------------------------------------------------------------

    174        # Cogent Communications        - United States
    3356       # Lumen / Level 3              - United States
    2914       # NTT Global IP Network        - International
    6939       # Hurricane Electric           - United States
    3257       # GTT Communications          - United States
    6461       # Zayo                         - United States
    1299       # Arelion                      - Sweden
    6762       # Telecom Italia Sparkle       - Italy
    6453       # Tata Communications         - International
    7473       # Singtel                      - Singapore
    3491       # PCCW Global                  - Hong Kong
    9498       # Bharti Airtel                - India
    15412      # FLAG Telecom                 - International
    15830      # Equinix                      - International
    1273       # Vodafone Global Backbone     - International


    # --------------------------------------------------------------------------
    # Satellite and other international connectivity providers
    # --------------------------------------------------------------------------

    12684      # SES                          - Luxembourg
    3605       # Guam Cablevision             - Guam
    55943      # ONATI                        - French Polynesia

)


# ------------------------------------------------------------------------------
# RIPEstat API endpoints
#
# asn-neighbours:
#   Returns observed BGP neighbour relationships for an ASN.
#
# announced-prefixes:
#   Returns IP prefixes announced by an ASN.
# ------------------------------------------------------------------------------

ENDPOINTS=(
    "asn-neighbours"
    "announced-prefixes"
)


# ------------------------------------------------------------------------------
# Check dependencies
# ------------------------------------------------------------------------------

for COMMAND in curl jq; do
    if ! command -v "$COMMAND" >/dev/null 2>&1; then
        echo "ERROR: Required command not found: $COMMAND"
        exit 1
    fi
done


# ------------------------------------------------------------------------------
# Initialise collection log
# ------------------------------------------------------------------------------

LOG_FILE="${OUTPUT_DIR}/collection.log"

log_message() {
    echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) $*" | tee -a "$LOG_FILE"
}

log_message "Starting Pacific BGP data collection"
log_message "Output directory: ${OUTPUT_DIR}"
log_message "Number of ASNs: ${#ASNS[@]}"
log_message "API endpoints: ${#ENDPOINTS[@]}"

SUCCESS_COUNT=0
FAILURE_COUNT=0


# ------------------------------------------------------------------------------
# Collect BGP data
# ------------------------------------------------------------------------------

for ASN in "${ASNS[@]}"; do

    log_message "Collecting data for AS${ASN}"

    for ENDPOINT in "${ENDPOINTS[@]}"; do

        OUTPUT_FILE="${OUTPUT_DIR}/AS${ASN}-${ENDPOINT}.json"

        URL="${API_URL}/${ENDPOINT}/data.json?resource=AS${ASN}"

        if curl -fsSL \
            --retry 3 \
            --connect-timeout 15 \
            --max-time 60 \
            "$URL" \
            -o "${OUTPUT_FILE}.tmp" &&
            jq -e '.status == "ok" and (.data | type == "object")' \
                "${OUTPUT_FILE}.tmp" >/dev/null 2>&1; then

            mv "${OUTPUT_FILE}.tmp" "$OUTPUT_FILE"

            log_message "SUCCESS: AS${ASN} - ${ENDPOINT}"

            SUCCESS_COUNT=$((SUCCESS_COUNT + 1))

        else

            rm -f "${OUTPUT_FILE}.tmp"

            log_message "ERROR: AS${ASN} - ${ENDPOINT}"

            FAILURE_COUNT=$((FAILURE_COUNT + 1))

        fi

        sleep "$REQUEST_DELAY"

    done

done


# ------------------------------------------------------------------------------
# Collection summary
# ------------------------------------------------------------------------------

log_message "Data collection completed"
log_message "Successful requests: ${SUCCESS_COUNT}"
log_message "Failed requests: ${FAILURE_COUNT}"
log_message "Results stored in: ${OUTPUT_DIR}"

if (( FAILURE_COUNT > 0 )); then
    exit 1
fi

exit 0
