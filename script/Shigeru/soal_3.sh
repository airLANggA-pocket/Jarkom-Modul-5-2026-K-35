#!/bin/sh
ip route replace default via 10.81.4.157
ip route replace 10.81.4.88/29 via 10.81.4.162
ip route
