# Peering Intelligence and Decision Making for ASREN Countries

## Overview

This lab introduces a data-driven approach to peering decisions using real-world Internet data sources, with a focus on the Arab States Research and Education Network (ASREN) region.

Participants will evaluate whether a research and education network, university network, ISP, content network or transit provider should interconnect with another network, where that interconnection could occur, and whether peering is technically and economically justified.

The exercise deliberately separates **organisation**, **Autonomous System Number (ASN)**, **observed Border Gateway Protocol (BGP) relationship**, **Internet Exchange Point (IXP) presence**, and **commercial relationship**. Public routing observations are evidence, but they do not by themselves prove whether a relationship is paid transit, settlement-free peering or another arrangement.

## Objectives

By the end of this lab, you will be able to:

- use PeeringDB to evaluate peering policy and IXP presence
- identify relevant ASNs for networks in the ASREN region
- distinguish between an organisation and the ASNs it operates
- analyse BGP routing visibility and observed neighbours using public tools
- identify possible upstream, downstream and peering relationships without overstating what public BGP data proves
- generate and review prefix filters using BGPQ4 and the appropriate Regional Internet Registry (RIR) Internet Routing Registry (IRR)
- compare direct, IXP and transit connectivity options
- make a peering recommendation based on technical, operational and economic evidence

## Regional Scope

For this exercise, use networks in one or more of the following ASREN countries:

- Algeria
- Djibouti
- Egypt
- Jordan
- Lebanon
- Mauritania
- Morocco
- Oman
- Palestine
- Somalia
- Sudan
- Syria
- Tunisia
- United Arab Emirates

> **Important:** Not every country or research and education network will have the same level of public PeeringDB, IRR or BGP information. Missing data is a finding. Do not invent an ASN, relationship or peering location when public evidence is incomplete.

## Scenario

You are the network engineer for a National Research and Education Network (NREN), university network or regional ISP in an ASREN country.

Your organisation wants to improve connectivity to research institutions, local users and major content networks. It also wants to understand whether existing transit paths could be supplemented or replaced by peering.

Your task is to investigate the evidence and recommend an interconnection strategy.

![Data-driven peering decision framework](../20260506_bdNOG/images/data%20driven%20peering%20decision%20framework.png)

## Scenario Assignment

Each group should be assigned one of the following scenarios. Where an ASN is not fixed, choose a real ASN from one of the ASREN countries listed above and record why you selected it.

### Scenario 1 — Content Peering with Google

**ASN X:** JUNet, AS35656, Jordanian Universities Network L.L.C.  
**ASN Y:** AS15169, Google

Investigate whether JUNet and Google have a practical opportunity to exchange traffic at a shared IXP.

A useful starting point is **Aqaba IX in Jordan**. PeeringDB lists both JUNet and Google at Aqaba IX. The PeeringDB exchange record shows JUNet with a **1 Gbit/s Open** connection and Google with a **100 Gbit/s Selective** connection. Treat these as published exchange records, not proof that the two networks have a bilateral BGP session.

### Scenario 2 — Research and Education Network Peering

**ASN X:** JUNet, AS35656, Jordan  
**ASN Y:** Select an NREN or university ASN from another ASREN country.

Candidate ASNs from the supplied research dataset include:

- AS3208 — Algerian Academic Research Network, Algeria
- AS2561 — Egyptian Universities Network, Egypt
- AS6879 — ENSTINET, Egypt
- AS30983 — CNRST, Morocco
- AS206350 — OMREN, Oman
- AS327764 — Somali Research & Education Network, Somalia
- AS39031 or AS47862 — ANKABUT / Khalifa University, United Arab Emirates

Determine whether direct peering is technically possible today. If no shared IXP is visible, identify what would have to change for direct interconnection to become practical.

### Scenario 3 — Transit vs Peering in Jordan

**ASN X:** Applied Science University, AS203931  
**ASN Y:** Jordanian Mobile Phone Services Ltd, AS48832

Public routing observations in the supplied dataset show AS48832 adjacent to AS203931 and classify the relationship as an upstream/peer observation. Other public sources describe AS48832 as an upstream of AS203931. Do **not** treat the observed AS path alone as proof of a commercial transit contract.

Investigate:

- what AS203931 originates
- how AS203931 currently reaches the wider Internet
- the network role of AS48832
- whether AS48832 is present at an IXP relevant to AS203931
- whether AS203931 could gain operational or economic value from joining an IXP directly
- whether direct peering, route-server peering or continued transit is the most realistic option

> **Naming caution:** Some public sources identify AS48832 as Jordanian Mobile Phone Services Ltd / Zain Jordan. Other sources expose upstream connectivity from AS48832 to Zain Omantel International ASNs. Keep the **ASN being analysed** separate from its parent group, brand and upstream networks.

### Scenario 4 — Domestic Peering

**ASN X:** Select an NREN or university ASN in an ASREN country.  
**ASN Y:** Select another network in the same country.

Suggested starting points from the supplied dataset include:

- **Egypt:** AS2561 Egyptian Universities Network and AS6879 ENSTINET
- **Lebanon:** AS12812 American University of Beirut and AS39010 TerraNet
- **Palestine:** AS20719 Birzeit University and AS12975 PALTEL
- **Morocco:** AS30983 CNRST and AS36884 Wana Corporate
- **Oman:** AS206350 OMREN and AS28885 Oman Telecommunications Company
- **Somalia:** AS327764 SomaliREN and AS37371 Hormuud Telecom Somalia
- **United Arab Emirates:** AS51182 United Arab Emirates University and AS15802 Emirates Integrated Telecommunications Company (du)

The goal is not to assume that two domestic networks should peer. Determine whether there is a shared interconnection point, sufficient traffic value, an appropriate peering policy and a technically feasible path.

### Scenario 5 — Multi-ASN Organisation Analysis

**ASN X:** Select an ASREN-region NREN, university or ISP.  
**ASN Y:** An organisation or group associated with multiple ASNs.

A useful Jordan case is the Zain ecosystem. Start with **AS48832** and investigate the distinction between:

- AS48832 — Jordanian Mobile Phone Services Ltd / Zain Jordan
- AS8529 — Zain Omantel International FZ-LLC
- AS59605 — Zain Omantel International FZ-LLC

Questions to answer include whether these ASNs have different access, transit or international roles, and which ASN is actually relevant to the proposed peering relationship.

Do not assume that common ownership or branding means the ASNs have the same routing policy.

## Evidence Provided for the Jordan Cases

The workshop dataset, checked on **29 November 2026**, records the following starting evidence:

| Network | Evidence in supplied dataset | Initial interpretation |
| --- | --- | --- |
| JUNet, AS35656 | Aqaba IX, 1,000 Mbit/s PeeringDB connection | IXP presence worth investigating |
| JUNet, AS35656 | AS8376 observed as a BGP neighbour | Existing external connectivity signal |
| Applied Science University, AS203931 | AS48832 observed as an upstream/peer neighbour | Investigate as possible upstream relationship |
| Aqaba IX | AS35656 and AS48832 are both publicly associated with the exchange | Possible shared interconnection environment |

Use these as **starting points**, then validate them against current primary or authoritative sources where possible.

## Tools and References

### Primary and operational sources

- PeeringDB: https://www.peeringdb.com/
- Aqaba IX on PeeringDB: https://www.peeringdb.com/ix/3366
- PeeringDB tutorial: https://tutorial.peeringdb.com/
- Internet Society Pulse IXP Tracker: https://pulse.internetsociety.org/en/ixp-tracker/
- RIPE Database: https://apps.db.ripe.net/db-web-ui/query
- AFRINIC WHOIS: https://afrinic.net/whois
- RIPEstat: https://stat.ripe.net/
- RIPE RIS Looking Glass: https://ris-live.ripe.net/

### Additional observation and comparison tools

- bgp.tools: https://bgp.tools/
- bgproutes.io: https://www.bgproutes.io/
- Peercortex: https://peercortex.org/
- Cloudflare Radar: https://radar.cloudflare.com/
- Hurricane Electric BGP Toolkit: https://bgp.he.net/
- IPinfo: https://ipinfo.io/

### Sources used for the supplied Jordan investigation

The 29 November 2026 working notes also used:

- PeeringDB Aqaba IX, exchange ID 3366: https://www.peeringdb.com/ix/3366
- IPinfo AS35656: https://ipinfo.io/AS35656
- IPinfo AS48832: https://ipinfo.io/AS48832
- ASN IPinfo App AS48832: https://asn.ipinfo.app/AS48832
- IPregistry AS35656: https://ipregistry.co/AS35656
- Whoer AS35656: https://whoer.com/asn/AS35656

> Third-party ASN services are useful for triangulation. Where ownership, registration or routing-policy information conflicts, prefer the relevant RIR database and current operator-published information. For IXP membership and port information, verify against the IXP or PeeringDB.

## Part 1 — ASN Identity and Network Role

For both ASN X and ASN Y:

1. Search the relevant RIR database.
2. Search PeeringDB.
3. Record the organisation name associated with the ASN.
4. Record the country and RIR.
5. Record the apparent network role, such as NREN, university, access ISP, content network, transit provider or infrastructure network.
6. Check whether the organisation appears to operate additional ASNs.

### Questions

- Does the ASN belong to the organisation you expected?
- Is the ASN currently active in global BGP?
- Does the organisation operate multiple ASNs?
- Do those ASNs appear to have different roles?
- Which ASN is relevant to the peering decision?

### Key Insight

An organisation may operate several ASNs for different purposes. Always investigate the **ASN actually carrying the traffic of interest** rather than relying only on organisation or brand names.

## Part 2 — Peering Policy and IXP Presence

Search for ASN Y in PeeringDB and, when available, the relevant IXP member list.

Record:

- PeeringDB network type
- peering policy, such as Open, Selective or Restrictive
- IXPs where ASN Y is present
- port speed where published
- IPv4 and IPv6 presence
- route-server availability
- published peering contact or operational requirements

Repeat for ASN X.

### Questions

- Do ASN X and ASN Y share an IXP?
- Does IXP presence represent a current connection, a planned connection or an outdated record?
- Does ASN Y's peering policy make a session realistic?
- Is direct bilateral peering required, or could a route server provide connectivity?
- Does the IXP have useful local or regional participants beyond the target network?

### Jordan Checkpoint — Aqaba IX

For the JUNet case, examine:

- JUNet, AS35656
- Google, AS15169
- Jordanian Mobile Phone Services Ltd, AS48832
- Aqaba IX, PeeringDB exchange 3366

Record the current port speeds and peering policies. Compare them with the workshop evidence from 29 November 2026.

**Do not equate common IXP presence with confirmed peering.** Two networks can be connected to the same switching fabric without establishing a BGP session with each other.

## Part 3 — Routing Visibility and Topology

Use at least two independent BGP observation sources, for example RIPE RIS plus bgp.tools.

Identify:

- originated IPv4 and IPv6 prefixes
- visible AS neighbours
- apparent upstreams
- apparent downstreams
- route visibility
- changes that might indicate multiple transit paths
- whether the ASN appears to be a stub, access, transit or content network

### Questions

- Is ASN Y globally visible?
- How many upstream relationships are visible?
- Is the observed relationship consistent across data sources?
- Is ASN Y carrying other networks' routes or mainly originating its own routes?
- Would direct peering plausibly shorten the AS path?
- Would it keep traffic local or regional?

> **Evidence warning:** An AS adjacency in a public BGP collector does not prove the commercial relationship between the networks. Label conclusions as observed, inferred or confirmed.

## Part 4 — Prefix Filtering with BGPQ4

As the ASREN region spans more than one RIR service area. Select the appropriate source for the ASN you are investigating.

Examples for RIPE-region Jordan ASNs:

```bash
bgpq4 -h whois.ripe.net -Jl PEERv4-IN AS35656
bgpq4 -h whois.ripe.net -Jl PEERv4-IN AS203931
bgpq4 -h whois.ripe.net -Jl PEERv4-IN AS48832
```

For an AFRINIC-region ASN, investigate the relevant AFRINIC IRR data and test the appropriate WHOIS source before relying on generated filters.

### Record

- the query used
- the IRR source
- the number of prefixes returned
- whether an AS-SET exists
- obvious missing or stale objects
- whether results agree with routes currently visible in global BGP

### Questions

- Is the IRR data complete?
- Is an AS-SET maintained?
- Does the generated prefix list match currently originated routes?
- Would you deploy the generated filter without additional validation?
- What additional checks would you perform using Route Origin Authorisations (ROAs) and Route Origin Validation (ROV)?

## Part 5 — Network Value Analysis

Evaluate the likely value of peering with ASN Y.

Consider:

- traffic exchanged with ASN Y today
- latency and path length through the current transit path
- content or user population reachable through ASN Y
- research and education traffic value
- regional resilience
- route diversity
- IPv6 support
- expected traffic growth
- operational overhead

Public metrics such as AS Cone, peer count, eyeball estimates and hosting estimates can provide context. They should not substitute for your own traffic data.

### Questions

- Is ASN Y likely to exchange meaningful traffic with ASN X?
- Is the value primarily economic, performance-related, resilience-related, research-related or a combination?
- Does the public topology suggest a useful relationship?
- What internal flow data would you want before making a production decision?

## Part 6 — Compare Interconnection Options

### Option A — Continue IP Transit

Possible advantages:

- simple operational model
- broad reachability
- no new IXP infrastructure required

Possible disadvantages:

- recurring transit cost
- potentially longer paths
- dependence on the transit provider

### Option B — Bilateral Peering at an IXP

Possible advantages:

- direct routing policy between the two ASNs
- potential latency and transit-cost reduction
- greater policy control

Possible disadvantages:

- peer must agree
- additional BGP operational work
- IXP port or transport costs may outweigh savings

### Option C — Multilateral Peering through an IXP Route Server

Possible advantages:

- rapid access to multiple participants
- less bilateral session overhead
- useful for an NREN or university entering an IXP ecosystem

Possible disadvantages:

- not every participant uses the route server
- peer policy may exclude some routes
- routing policy may be less granular than a bilateral session

### Option D — Private Network Interconnect

Possible advantages:

- dedicated capacity
- strong control over traffic engineering

Possible disadvantages:

- usually requires sufficient traffic volume to justify cross-connect, transport and port costs
- provides access to one counterpart rather than the wider IXP ecosystem

## Part 7 — Economic and Operational Evaluation

Estimate or obtain:

- IXP port cost
- cross-connect cost
- transport cost to the IXP
- router port and optics cost
- expected traffic volume
- current transit unit cost
- expected transit traffic avoided
- engineering and monitoring overhead
- redundancy requirements

A simple first-pass model is:

```text
Monthly peering cost
= IXP port
+ cross-connect
+ transport
+ allocated equipment/operations cost

Estimated monthly transit saving
= traffic shifted from transit × effective transit unit cost
```

### Questions

- Is peering expected to reduce cost?
- If not, does improved latency or resilience justify the cost?
- At what traffic level does the peering option become financially attractive?
- Does the IXP provide value from other peers beyond ASN Y?

## Part 8 — Evidence Quality

For every material claim, classify the evidence.

| Evidence level | Meaning | Example |
| --- | --- | --- |
| Confirmed | Operator, RIR or IXP source directly supports the claim | PeeringDB lists AS35656 at Aqaba IX with a 1G port |
| Observed | Public routing data shows a technical signal | RIPE RIS observes AS203931 adjacent to AS48832 |
| Inferred | Several observations support a conclusion but do not prove it | AS48832 probably provides upstream connectivity to AS203931 |
| Unknown | Available evidence is insufficient | Commercial terms between two ASNs |

This distinction is especially important when comparing peering and transit.

## Final Task — Recommendation

Prepare a short operator-style recommendation covering:

1. **Identity** — Which organisations and ASNs are actually involved?
2. **Current state** — What does public routing evidence show today?
3. **Location** — Is there a shared IXP or realistic interconnection location?
4. **Policy** — Are the published peering policies compatible?
5. **Routing** — What prefixes would be exchanged and how would they be filtered?
6. **Value** — What traffic, latency, resilience or research benefit is expected?
7. **Cost** — What new costs would be introduced and what transit cost might be avoided?
8. **Risk** — What evidence is missing or uncertain?
9. **Decision** — Peer, continue transit, investigate further, or use a combination.

Your recommendation should separate **verified facts** from **engineering judgement**.

# Worked Example — JUNet, Google and Aqaba IX

## Scenario

**ASN X:** AS35656 — JUNet, Jordanian Universities Network L.L.C.  
**ASN Y:** AS15169 — Google  
**Candidate IXP:** Aqaba IX, Jordan

## Starting Evidence

The workshop dataset records JUNet at Aqaba IX with a **1 Gbit/s** connection. Current PeeringDB data should be checked during the lab. PeeringDB has listed JUNet at 1 Gbit/s with an Open policy and Google at 100 Gbit/s with a Selective policy.

This creates a credible **peering opportunity to investigate**. It does not prove that JUNet and Google exchange routes directly.

## Investigation

1. Confirm both ASNs in the relevant registry.
2. Check current PeeringDB entries for both networks.
3. Confirm both are currently connected to Aqaba IX.
4. Compare IPv4 and IPv6 presence.
5. Check whether JUNet receives Google routes through the Aqaba IX route server, a bilateral session or an existing upstream.
6. Examine traceroutes and BGP data from suitable vantage points.
7. Compare the current path with the potential direct IXP path.
8. Review JUNet traffic data to Google destinations.
9. Determine whether Google's published peering requirements are met.
10. Estimate whether the existing 1 Gbit/s JUNet port is sufficient for the expected traffic.

## Example BGPQ4 Check

```bash
bgpq4 -h whois.ripe.net -Jl PEERv4-IN AS35656
```

For Google, investigate Google's published routing objects and peering guidance before building a production filter. Do not assume that querying a single ASN will represent every route Google might advertise at a particular exchange.

## Decision Framework

A good answer will not simply say "peer with Google". It should determine:

- whether a BGP session is currently possible at Aqaba IX
- whether the session would be route-server or bilateral
- what routes would actually be exchanged
- whether JUNet's traffic volume justifies the arrangement
- whether the 1 Gbit/s connection creates a capacity constraint
- whether the path improves latency and keeps more traffic local or regional

# Worked Example — Applied Science University and AS48832

## Scenario

**ASN X:** AS203931 — Applied Science University, Jordan  
**ASN Y:** AS48832 — Jordanian Mobile Phone Services Ltd / Zain Jordan

## Starting Evidence

The supplied dataset records AS48832 adjacent to AS203931. Public routing sources also identify AS48832 as an upstream or immediately adjacent network for AS203931.

AS48832 is also present at Aqaba IX. The exercise is therefore not merely "should these two ASNs peer?" It asks whether AS203931 should continue to depend on its current external connectivity model or whether joining an IXP could improve cost, resilience or routing control.

## Questions

- Is AS48832 the only visible upstream for AS203931?
- Does AS203931 have sufficient traffic to justify independent IXP connectivity?
- Would joining Aqaba IX create useful paths to networks other than AS48832?
- Could an IXP connection improve resilience if the physical transport still depends on the same carrier?
- Would peering with networks already reached through AS48832 reduce transit usage?
- What is the relationship between AS48832 and the Zain Omantel International ASNs visible upstream of it?

## Example BGPQ4 Checks

```bash
bgpq4 -h whois.ripe.net -Jl AS203931
bgpq4 -h whois.ripe.net -Jl AS48832
```

Compare the IRR results with current global BGP observations and Route Origin Authorisations before proposing production filters.

## Key Takeaways

- Organisation names and brand names are not substitutes for ASN analysis.
- An observed BGP adjacency does not prove a commercial transit relationship.
- IXP presence does not prove two members peer with each other.
- A large network is not automatically a valuable peering target.
- NREN peering decisions can be driven by performance and resilience as well as transit savings.
- Port speed matters. A 1 Gbit/s IXP connection can become the limiting factor if new high-volume content traffic is attracted to the exchange path.
- Always compare public routing evidence with the network's own traffic measurements.
- When evidence conflicts, prefer the relevant RIR, the network operator and the IXP as authoritative sources for their respective data.

## Optional Extension

- Compare Aqaba IX with another regional IXP and determine whether remote peering would be justified.
- Compare one NREN-to-NREN relationship across two ASREN countries.
- Identify universities that currently appear single-homed and evaluate realistic resilience options.
- Compare observed BGP neighbours with RIR IRR policy objects and explain inconsistencies.
- Test IPv4 and IPv6 separately. Do not assume the topology is the same.
- Use traceroute or looking-glass evidence to test whether a proposed peering relationship would actually shorten the path.
