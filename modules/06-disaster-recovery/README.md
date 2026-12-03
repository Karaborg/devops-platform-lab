# 06 · Disaster recovery

**Goal:** design, run and measure a failover myself, including the traffic switch, and leave behind a runbook someone else could follow.

**Starting point:** 🟡 Took part in DR drills on the application side (monitoring the app during failover); load balancer and traffic switching were handled by others.

## Build

- [ ] PostgreSQL primary on `lab-w1`, streaming replica on `lab-w2`.
- [ ] Backups with pgBackRest (full + incremental, WAL archiving), point-in-time recovery test.
- [ ] HAProxy in front of the database / app so clients follow the primary.
- [ ] Define targets: **RPO** (how much data can we lose) and **RTO** (how long can we be down).

## Drills

- [ ] **Planned switchover:** promote the replica, repoint traffic, rebuild the old primary as replica.
- [ ] **Unplanned failover:** kill the primary VM mid-traffic; measure real RTO and RPO with a load generator writing timestamps.
- [ ] **Restore from backup** to a fresh VM; measure time to restore.
- [ ] **Bad change / data corruption:** recover with PITR.

## Deliverables

- [ ] Runbook: step by step, with verification after every step.
- [ ] Measured results vs. targets, and what I'd change.

## Notes

## Interview story
