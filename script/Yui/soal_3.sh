#!/bin/sh
ip route replace default via 10.81.4.117
ip route replace 10.81.0.0/23 via 10.81.4.110
ip route replace 10.81.4.32/28 via 10.81.4.138
ip route replace 10.81.4.0/27 via 10.81.4.134
ip route
