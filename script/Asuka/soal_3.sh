#!/bin/sh
ip route replace default via 10.81.4.165
ip route replace 10.81.3.128/26 via 10.81.4.122
ip route replace 10.81.4.48/29 via 10.81.4.142
ip route
