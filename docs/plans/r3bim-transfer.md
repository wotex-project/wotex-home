# Residential controller transfer

## Source and destination

The transfer baseline is `e6a2321b520a977974dbf28b970c6de5fa543d9d`. Continue the
[WOH contracts](../specs/WOH-index.md), [delivery plan](implementation.md),
host tooling, fixtures and tests together at `r3bim/home/`. HM.01 and H0 in
R3BIM track receipt and cutover. The older code remains available for rollback.
Carry urgent maintenance fixes forward by source revision and repeat the
affected tests. Review any newer source tree before closing the transfer.

## Recorded development checks

The transfer comparison covered all 1,503 tracked baseline files. Of these,
1,482 matched byte for byte and 21 had documented changes. A live cutover
remains unqualified. Use the destination's
`docs/evidence/H0-home-transfer.md` and `scripts/check_home_port.py --historical`
for the original snapshot after development continues. Keep reviewing later
changes separately. The historical comparison cannot validate current behavior.

The destination's `docs/evidence/H0-release-succession.md` records the
synthetic old and new release drill, refusal of a second writer, rollback
before handoff and recovery of an uncertain outcome. No household installation
participated. The destination's `docs/evidence/H0-English.md` covers local
recordings generated for tests. The installed English milestone remains open.

## Acceptance and stop conditions

1. Compare all tracked blobs, modes and moved workflow paths with the source
   revision using R3BIM's `scripts/check_home_port.py`. Preserve the historical
   rule modules used to exercise real v3 admissions at `cf65675`. A missing
   module or a changed source digest blocks this check.
2. Run the independent catalogue, locked build, controller, pairing, release
   inventory, host and restore tests. The original qualification ledger remains
   historical evidence. Requalify each new target and keep dispatch guarded.
3. Before any service change, verify a consistent private backup and matched
   restore with the old release. Stop the previous authority. Verify the same
   installation, database and credential identities and lock refusal for a
   second writer. Reconcile uncertain outcomes before enabling effects.
4. On failure stop the replacement, restore the matched release and private
   backup under exclusive custody and check continuity before resuming.
   Preserve pending commands and original receipts through the drill.

The source move neither installs a service nor retires a running deployment.
Do not put operator exports, credentials, recordings or device inventories in
either repository. Archival requires a separate decision after the exit checks.
