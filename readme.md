##################################
##### Configurando no Ubuntu #####
##################################

Ambiente provisionado com terragrunt / terraform

################
##### Instalando o Apache, e liberando no Firewall
################

sudo apt update -y
sudo apt install apache2
sudo ufw allow 'Apache'
sudo ufw status

###############
##### Iniciando o serviço e configurando o auto Start
###############

sudo systemctl start apache2
sudo systemctl enable apache2
sudo systemctl status apache2

##################
##### Configurando um Site Apache que exibe o hostname do Servidor
##################

sudo bash -c 'echo "<html><body><h2>Meu Servidor Web</h2><br><h3>Endereço: $(hostname -f)</h3></body></html>" > /var/www/html/index.html'

###############
##### Preprando o ambiente e instalando o Agent AWS DRS
###############

sudo mkdir /opt/agente
sudo chown ubuntu:ubuntu /opt/agente
cd /opt/agent/

wget -O ./aws-replication-installer-init https://aws-elastic-disaster-recovery-us-east-2.s3.us-east-2.amazonaws.com/latest/linux/aws-replication-installer-init

chmod +x aws-replication-installer-init; sudo ./aws-replication-installer-init --region us-east-2 --aws-access-key-id coloque_aqui --aws-secret-access-key coloque_aqui
