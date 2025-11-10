# aprendendo-terraform

Este repositório contém exemplos simples para aprender a usar o Terraform com a AWS.

IMPORTANTE: NÃO armazene credenciais (chaves AWS, arquivos .pem, etc.) no repositório. Use variáveis de ambiente, o AWS CLI (`~/.aws/credentials`) ou um provedor de segredos seguro.

## Pré-requisitos

- Terraform instalado (versão compatível com o provider AWS usado)
- AWS CLI (opcional, para configurar credenciais)
- Conta AWS com permissões para criar instâncias EC2

## Arquivos principais

- `instance.tf` — exemplo de criação de uma instância EC2
- `.terraform.lock.hcl` — lockfile dos provedores (comitado)
- `.gitignore` — ignora estado e arquivos sensíveis

## Como usar (PowerShell)

1. Inicializar o diretório Terraform:

```powershell
terraform init
```

2. (Opcional) Criar e salvar um plano de execução:

```powershell
# cria o plano e salva em plano-mudancas.terraform
terraform plan -out plano-mudancas.terraform
```

3. Aplicar o plano salvo (ou aplicar diretamente):

```powershell
# aplicar o plano salvo
terraform apply plano-mudancas.terraform

# OU aplicar diretamente (irá pedir confirmação)
terraform apply
```

4. Ver o estado/saída:

```powershell
terraform show
```

5. Para destruir os recursos criados:

```powershell
terraform destroy
# ou sem confirmação
terraform destroy -auto-approve
```

## Como configurar credenciais (recomendado)

1) Usando AWS CLI (mais simples):

```powershell
# irá pedir AWS Access Key, Secret e região
aws configure
```

2) Ou temporariamente via variáveis de ambiente (PowerShell):

```powershell
$env:AWS_ACCESS_KEY_ID = 'AKIA...'
$env:AWS_SECRET_ACCESS_KEY = '...'
$env:AWS_DEFAULT_REGION = 'us-east-1'
```

OBS: Prefira `aws configure` (arquivo `~/.aws/credentials`) ou o uso de perfis, ao invés de variáveis colocadas em arquivos do projeto.

## Segurança

- Se você já colocou uma chave real no repositório, revogue/rotacione a chave imediatamente no console da AWS.
- Não commite arquivos `terraform.tfstate` nem `.tfvars` contendo segredos.
- Use `.gitignore` (já presente) para evitar enviar arquivos sensíveis.

## Contribuições

Este repositório é apenas para aprendizado. Sinta-se à vontade para abrir issues com dúvidas ou melhorias.

---
Gerado como README inicial com instruções básicas em Português (BR).