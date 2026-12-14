#!/bin/bash
set -e
R=hewerton/v2; F=/var/lib/mosquitto/dynamic-security.json
C="mosquitto_ctrl -h 127.0.0.1 -u hewerton_photographer -P ${FOTOGRAFO_SENHA:?defina FOTOGRAFO_SENHA}"
$C dynsec createRole photographer
for T in publishClientToBroker publishBrokerToClient subscribeLiteral; do
  $C dynsec addRoleACL photographer $T "$R/#" allow
done
$C dynsec addClientRole hewerton_photographer photographer 10
for T in publishClientToBroker publishBrokerToClient subscribe unsubscribe; do $C dynsec setDefaultACLAccess $T deny; done
$C dynsec createRole public
$C dynsec addRoleACL public subscribeLiteral "$R/albums/+" allow
$C dynsec addRoleACL public subscribeLiteral "$R/photos/+/preview/meta" allow
$C dynsec addRoleACL public subscribeLiteral "$R/photos/+/preview/chunk/+" allow
$C dynsec addRoleACL public subscribeLiteral "$R/downloads/+/meta" allow
$C dynsec addRoleACL public subscribeLiteral "$R/downloads/+/chunk/+" allow
$C dynsec addRoleACL public publishBrokerToClient "$R/albums/#" allow
$C dynsec addRoleACL public publishBrokerToClient "$R/photos/+/preview/#" allow
$C dynsec addRoleACL public publishBrokerToClient "$R/downloads/#" allow
$C dynsec addRoleACL public publishClientToBroker "$R/selections/#" allow
$C dynsec createClient gallery_public -p "${PUBLICA_SENHA:?defina PUBLICA_SENHA}"
$C dynsec addClientRole gallery_public public
echo "Pronto."
