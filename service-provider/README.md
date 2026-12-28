# service-provider addressing

This is the addressing plan. The saved router configs in `configs/` apply it at deploy.

## Scheme

| Item | Format |
|---|---|
| IPv4 loopback | `10.255.0.N/32` |
| IPv6 loopback | `fd00::N/128` |
| IPv4 link | `10.10.X.Y/31` |
| IPv6 link | `fd00:X::Y/127` |
| ISO NET | area `49.0001`, system ID from the IPv4 loopback padded to 12 digits, selector `00` |

N is 1 and 2 for P1 and P2, and 11 to 14 for PE1 to PE4. On each link, the first router listed in `topology.clab.yml` takes the even address.

The P1 to P2 link uses `fd00:12::` for IPv6, so that it does not overlap the loopbacks in `fd00::`.

## Loopbacks and ISO NET

| Router | IPv4 (lo0) | IPv6 (lo0) | ISO NET |
|---|---|---|---|
| p1 | 10.255.0.1/32 | fd00::1/128 | 49.0001.0102.5500.0001.00 |
| p2 | 10.255.0.2/32 | fd00::2/128 | 49.0001.0102.5500.0002.00 |
| pe1 | 10.255.0.11/32 | fd00::11/128 | 49.0001.0102.5500.0011.00 |
| pe2 | 10.255.0.12/32 | fd00::12/128 | 49.0001.0102.5500.0012.00 |
| pe3 | 10.255.0.13/32 | fd00::13/128 | 49.0001.0102.5500.0013.00 |
| pe4 | 10.255.0.14/32 | fd00::14/128 | 49.0001.0102.5500.0014.00 |

## Links

### p1

| Interface | Neighbor | IPv4 | IPv6 |
|---|---|---|---|
| et-0/0/0 | p2 et-0/0/0 | 10.10.0.0/31 | fd00:12::0/127 |
| et-0/0/1 | pe1 et-0/0/0 | 10.10.1.0/31 | fd00:1::0/127 |
| et-0/0/2 | pe2 et-0/0/0 | 10.10.1.2/31 | fd00:1::2/127 |
| et-0/0/3 | pe3 et-0/0/0 | 10.10.1.4/31 | fd00:1::4/127 |
| et-0/0/4 | pe4 et-0/0/0 | 10.10.1.6/31 | fd00:1::6/127 |

### p2

| Interface | Neighbor | IPv4 | IPv6 |
|---|---|---|---|
| et-0/0/0 | p1 et-0/0/0 | 10.10.0.1/31 | fd00:12::1/127 |
| et-0/0/1 | pe1 et-0/0/1 | 10.10.2.0/31 | fd00:2::0/127 |
| et-0/0/2 | pe2 et-0/0/1 | 10.10.2.2/31 | fd00:2::2/127 |
| et-0/0/3 | pe3 et-0/0/1 | 10.10.2.4/31 | fd00:2::4/127 |
| et-0/0/4 | pe4 et-0/0/1 | 10.10.2.6/31 | fd00:2::6/127 |

### pe1

| Interface | Neighbor | IPv4 | IPv6 |
|---|---|---|---|
| et-0/0/0 | p1 et-0/0/1 | 10.10.1.1/31 | fd00:1::1/127 |
| et-0/0/1 | p2 et-0/0/1 | 10.10.2.1/31 | fd00:2::1/127 |

### pe2

| Interface | Neighbor | IPv4 | IPv6 |
|---|---|---|---|
| et-0/0/0 | p1 et-0/0/2 | 10.10.1.3/31 | fd00:1::3/127 |
| et-0/0/1 | p2 et-0/0/2 | 10.10.2.3/31 | fd00:2::3/127 |

### pe3

| Interface | Neighbor | IPv4 | IPv6 |
|---|---|---|---|
| et-0/0/0 | p1 et-0/0/3 | 10.10.1.5/31 | fd00:1::5/127 |
| et-0/0/1 | p2 et-0/0/3 | 10.10.2.5/31 | fd00:2::5/127 |

### pe4

| Interface | Neighbor | IPv4 | IPv6 |
|---|---|---|---|
| et-0/0/0 | p1 et-0/0/4 | 10.10.1.7/31 | fd00:1::7/127 |
| et-0/0/1 | p2 et-0/0/4 | 10.10.2.7/31 | fd00:2::7/127 |

Management addresses are left out: containerlab assigns them at deploy time.
