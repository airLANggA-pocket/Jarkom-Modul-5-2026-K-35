#!/bin/sh
ip route replace default via 10.81.4.113
ip route replace 10.81.3.224/27 via 10.81.4.130
ip route
