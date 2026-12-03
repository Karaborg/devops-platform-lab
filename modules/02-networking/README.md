# 02 · Networking

**Goal:** understand and debug the network under my applications myself: addressing, routing, DNS, TLS and load balancing, down to the packet level.

**Starting point:** ❌ Networking was always handled by a separate team.

## Build

- [ ] **Fundamentals on the lab:** IP / CIDR, gateway, `ip addr`, `ip route`, `nmcli` connection profiles, MTU.
- [ ] **Second subnet:** add a `labnet2` (192.168.200.0/24), turn `lab-cp1` into a router between the two (IP forwarding, firewalld masquerade / policies), static routes on the others.
- [ ] **DNS:** run a small DNS server (dnsmasq or BIND) for `lab.local`, A / CNAME / PTR records, point the VMs at it, debug with `dig` and `dig +trace`.
- [ ] **TLS:** create a private CA, issue server certificates with SANs, inspect them with `openssl s_client` and `openssl x509 -text`, check chain and expiry.
- [ ] **Load balancer:** HAProxy on `lab-cp1` in front of Nginx on `lab-w1` and `lab-w2`: health checks, round robin vs. leastconn, TLS termination, stats page.

## Break and fix

- [ ] Wrong default route on one VM → find it with `ip route get` and `traceroute`.
- [ ] DNS answers but the app still fails → stale `/etc/hosts`, `nsswitch.conf` order, search domains.
- [ ] Expired / mismatched certificate → read the exact error with `openssl s_client` and `curl -v`.
- [ ] One backend down → watch HAProxy take it out, then bring it back.
- [ ] "It's slow / connections hang" → capture with `tcpdump`, read the TCP handshake, find resets and retransmissions; check sockets with `ss -tanp`.

## Notes

## Interview story
