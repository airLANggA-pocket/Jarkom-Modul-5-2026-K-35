#!/bin/sh
ip route replace default via 10.81.4.145
ip route replace 10.81.3.192/27 via 10.81.4.126
ip route replace 10.81.4.72/29 via 10.81.4.154
ip route
