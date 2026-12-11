# Pacific BGP dependency analysis

Version 1.0.0 | 8 December 2026 

A reproducible toolkit for examining Pacific Internet routing dependencies and potential changes associated with RETN (AS9002). It collects public data, not traffic measurements or legal evidence.

On 10 December 2026, the Internet Society published a [statement expressing concern about the international implications](https://www.internetsociety.org/news/statements/2026/restricting-retn-network-interconnections-abroad-threatens-the-open-globally-connected-internet/) of the US Bureau of Industry and Security determination restricting RETN's network interconnections. The determination provides an opportunity to investigate how regulatory decisions affecting international transit providers may influence Internet connectivity in geographically distant markets.

This research examines potential dependencies between RETN, international transit providers and Pacific telecommunications operators. It considers routing, physical infrastructure, commercial relationships, corporate ownership and regulatory exposure. Public Border Gateway Protocol (BGP) observations will be used to assess changes in routing diversity and reachability before and after implementation of the determination.

The objective is to better understand the resilience of Pacific Internet connectivity to international regulatory and geopolitical developments, including circumstances where domestic telecommunications infrastructure remains operational.

## Quick start (Ubuntu 24.04)

```bash
sudo apt update
sudo apt install -y python3 curl jq
chmod +x scripts/*.sh
./scripts/collect_pacific_bgp_data.sh --asn 38800 --asn 9002
./scripts/collect_peeringdb_data.sh --asn 4637
./scripts/collect_bgp_state.sh --asn 38800 --at 2026-11-26T00:00:00Z --max-prefixes 2
```

The last command is a small historical pilot. Omit `--max-prefixes` for all returned prefixes and `--asn` for the entire inventory. Large runs can take hours. The collector prints its output directory. Use that exact directory in the next command.

```bash
./scripts/analyse_retn_paths.sh data/raw/REPLACE_WITH_STATE_DIRECTORY --output results/tables/before.csv
./scripts/collect_bgp_state.sh --asn 38800 --at 2027-01-02T00:00:00Z --max-prefixes 2
./scripts/analyse_retn_paths.sh data/raw/REPLACE_WITH_SECOND_STATE_DIRECTORY --output results/tables/after.csv
./scripts/compare_snapshots.sh results/tables/before.csv results/tables/after.csv --output results/tables/comparison.csv
```

The January example must be run after that date. Use `--help` on any script for options. Python uses only the standard library. curl and jq are optional for manual inspection.

## Repository layout

- `config/`: central ASN inventory, descriptive names and verification status.
- `scripts/`: collection and analysis entry points.
- `data/raw/`: timestamped JSON, manifests and logs.
- `data/processed/`: reserved for derived datasets.
- `results/tables/`: CSV outputs.
- `results/charts/`: reserved for visualisations.
- `docs/`: methodology, research questions and references.
- `tests/`: offline synthetic tests.

## Validation and limitations

Run `python3 -m unittest discover -s tests -v`. Inventory labels are preliminary and require verification. Live API behaviour has not been tested. PeeringDB collection is current, not historical, and does not implement pagination. Check returned records and API limits. Historical prefix queries and timestamps should be validated against returned metadata before drawing conclusions. Missing observations are not outages. See [methodology](docs/methodology.md).

Raw data and results are ignored by Git by default. Review source terms before redistributing data.
