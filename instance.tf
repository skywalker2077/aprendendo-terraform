# Configuração do provedor AWS
# AVISO: NÃO coloque suas credenciais diretamente neste arquivo.
# Use variáveis de ambiente ou um arquivo de credenciais para produção.
provider "aws" {
  region = "us-east-1"
  profile = "aprendendo-terraform"
  # NÃO insira credenciais aqui. Use variáveis de ambiente, o arquivo ~/.aws/credentials
  # ou o AWS CLI/SDK para autenticação. Exemplos (não colocar literalmente):
  # access_key = "YOUR_ACCESS_KEY"
  # secret_key = "YOUR_SECRET_KEY"
}

# Recurso de instância EC2
resource "aws_instance" "example" {
  ami           = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI mais recente (us-east-1)
  instance_type = "t3.micro"               # Tipo de instância (verificar elegibilidade free tier)

  tags = {
    Name = "ExemploInstancia"
  }
}