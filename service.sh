#!/bin/bash

package="httpd"
service="httpd"
host=$(hostname)

if rpm -q "$package" >/dev/null 2>&1; then
   echo "$package is installed in the server $host"
else
   echo "$package is not installed"
    if yum install $package -y >/dev/null 2>&1; then
      echo "Installing the package $package"
    else
      echo "Installation error in $host of $package package"
      exit 1
    fi
fi

if ! systemctl is-active $service >/dev/null 2>&1; then
   systemctl start $service >/dev/null 2>&1
   echo "starting the service"
else
   echo " $service is already running"
fi
