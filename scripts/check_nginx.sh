#!/bin/bash
SERVICE="nginx"
HOST=$(hostname)
echo "Health check on $HOST "
if systemctl is-active --quiet "$SERVICE" ; then 
      echo "ok : $SERVICE is running on $HOST "
else 
   echo "$SERVICE is not running on $HOST"
fi
 
