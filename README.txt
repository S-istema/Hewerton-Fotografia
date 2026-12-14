HEWERTON FOTOGRAFIA — MQTT / MOSQUITTO

FUNCIONAMENTO
- Todas as fotos aparecem com marca-d'água (gravada na prévia e repetida na tela).
- Cada foto tem ID único e o nome de quem é. Cada álbum tem nome.
- Painel do fotógrafo: entra só com a senha, que pode ser alterada no próprio painel.
- Fotos com "Liberar download" ganham selo verde e botão "Baixar foto" (arquivo original).

INSTALAÇÃO
1. Mosquitto 2.x em servidor com DNS e certificado TLS. Copie mosquitto_conf.example para mosquitto.conf (troque SEU_DOMINIO) e reinicie.
2. mosquitto_ctrl dynsec init /var/lib/mosquitto/dynamic-security.json hewerton_photographer
   Reinicie o Mosquitto.
3. FOTOGRAFO_SENHA=... PUBLICA_SENHA=... ./dynsec_setup.sh
4. No topo do script do index.html, preencha broker, publicUser e publicPass.
5. Publique o index.html em hospedagem HTTPS.

SENHA PELO SERVIDOR
mosquitto_ctrl -u hewerton_photographer -P ATUAL dynsec setClientPassword hewerton_photographer NOVA

AVISOS
- Não testado contra um broker real; confira os comandos com "mosquitto_ctrl dynsec help".
- Marca-d'água dificulta, mas não impede captura de tela.
- A liberação é pública: qualquer visitante vê o botão de download das fotos liberadas.
- O arquivo baixado é o original, sem marca-d'água.
- Nomes e IDs ficam visíveis a qualquer visitante.
