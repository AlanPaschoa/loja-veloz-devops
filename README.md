# E-Commerce Loja Veloz: Engenharia de Microsserviços e Infraestrutura DevOps

Este repositório reúne o planejamento arquitetural e os artefatos de implementação da malha de microsserviços da plataforma Loja Veloz. O ecossistema foi projetado sob a ótica cloud-native, priorizando alta disponibilidade, resiliência operacional, escalabilidade dinâmica e automação integral da infraestrutura.

# Vídeo Pitch

## Link: https://youtu.be/ZBMiO6SF4Sc

## Propósito do Projeto
O desenvolvimento desta solução visa entregar uma arquitetura modular, escalável e aderente às práticas modernas de engenharia de software em nuvem. Para isso, o escopo contempla:

- Microsserviços;

- Conteinerização;

- Orquestração de containers;

- Infraestrutura como Código (IaC);

- Automação de pipelines de CI/CD.


## Arquitetura e Componentes do Sistema

A aplicação é dividida em serviços de responsabilidade única, desenvolvidos na linguagem Go (Golang) buscando alta performance e consumo reduzido de memória. Os módulos do sistema são:

- API Gateway (Porta 3000): Concentrador de requisições encarregado do roteamento inteligente e da segurança de borda;

- Serviço de Pedidos (Porta 3001): O centro da aplicação, responsável pelo processamento e gestão do fluxo transacional de compras;

- Serviço de Estoque (Porta 3002): Gerenciador de inventário responsável pela atualização e reserva de produtos em tempo real;

- Serviço de Pagamentos (Porta 3003): Integrador encarregado da comunicação e validação de transações junto a gateways financeiros para operações de Pix e Cartão.

## Organização do Repositório

# E-Commerce Loja Veloz: Engenharia de Microsserviços e Infraestrutura DevOps

Este repositório reúne o planejamento arquitetural e os artefatos de implementação da malha de microsserviços da plataforma Loja Veloz. O ecossistema foi projetado sob a ótica cloud-native, priorizando alta disponibilidade, resiliência operacional, escalabilidade dinâmica e automação integral da infraestrutura.

## Propósito do Projeto
O desenvolvimento desta solução visa entregar uma arquitetura modular, escalável e aderente às práticas modernas de engenharia de software em nuvem. Para isso, o escopo contempla:
- Microsserviços
- Conteinerização
- Orquestração de containers
- Infraestrutura como Código (IaC)
- Automação de pipelines de CI/CD

## Arquitetura e Componentes do Sistema
A aplicação é dividida em serviços de responsabilidade única, desenvolvidos na linguagem Go (Golang) buscando alta performance e consumo reduzido de memória. Os módulos do sistema são:
- **API Gateway (Porta 3000):** Concentrador de requisições encarregado do roteamento inteligente e da segurança de borda.
- **Serviço de Pedidos (Porta 3001):** O centro da aplicação, responsável pelo processamento e gestão do fluxo transacional de compras.
- **Serviço de Estoque (Porta 3002):** Gerenciador de inventário responsável pela atualização e reserva de produtos em tempo real.
- **Serviço de Pagamentos (Porta 3003):** Integrador encarregado da comunicação e validação de transações junto a gateways financeiros para operações de Pix e Cartão.

## Organização do Repositório
```
├── .github/
│   └── workflows/          # Pipelines automatizadas de CI/CD (GitHub Actions)
├── k8s/                    # Manifestos de Deployment, Service, ConfigMaps e Secrets
├── local-dev/              # Arquivos de suporte ao ambiente local (Docker Compose)
├── services/               # Código-fonte de cada microsserviço especialista
│   ├── api-gateway/
│   ├── estoque-service/
│   ├── pagamentos-service/
│   └── pedidos-service/
├── terraform/              # Scripts de automação de infraestrutura como código
├── index.html
└── README.md
```

## Tecnologias e Práticas Operacionais

### Automação de Ambiente Local usando Docker Compose

O Docker Compose foi utilizado com o objetivo de centralizar, isolar e estruturar a infraestrutura de suporte e as dependências locais. Os principais benefícios obtidos incluem:

- Isomorfismo e padronização do ambiente de desenvolvimento;

- Simplificação do processo de onboarding e setup da aplicação;

- Portabilidade multiplataforma;

- Ambientes de desenvolvimento e produção com menor divergência.

### Orquestração e Resiliência em Kubernetes

O ambiente produtivo utiliza manifestos puramente declarativos para assegurar alta estabilidade.

- Deployments;

- Services;

- ConfigMaps;

- Secrets.

### Escalabilidade Dinâmica

Configuração do Horizontal Pod Autoscaler (HPA) para expandir infraestrutura de 3 para até 10 pods por serviço, considerando o consumo real de processamento. Além da utilização de Self-Healing, sendo a implementação de sondas de saúde (Liveness e Readiness Probes) para detecção automática e reinicialização de instâncias degradadas.

### Estratégia de Deploy (Canary Deployment)

Para minimizar os impactos e riscos associados a novas atualizações, o pipeline adota a metodologia de implantação Canary. O fluxo direciona de forma controlada apenas 5% do tráfego inicial para a nova versão da aplicação, possibilitando validações em tempo real e capacidade de rollback imediato e automatizado caso anomalias sejam identificadas pela telemetria.

### Esteira de Integração e Entrega Contínua (CI/CD)

Pipeline desenvolvida utilizando a plataforma GitHub Actions, executando as seguintes etapas:

- Compilação multi-stage automatizada da aplicação.

- Inspeção estática de segurança e varredura de vulnerabilidades nas imagens de contêiner.

- Eliminação de falhas manuais na esteira de software.

- Publicação dos artefatos validados em registros de contêineres privados e seguros.

### Infraestrutura como Código (IaC)

Gerenciamento declarativo que viabiliza o provisionamento reproduzível de toda a camada de rede, topologia e computação em nuvem necessária para sustentar a aplicação.

# Instruções para Execução Local (Utilização de terminais separados)

### Inicialização do API Gateway
cd services/api-gateway
go run main.go


### Inicialização do Serviço de Pedidos
cd services/pedidos-service
go run main.go


### Inicialização do Serviço de Estoque
cd services/estoque-service
go run main.go

### Inicialização do Serviço de Pagamentos
cd services/pagamentos-service
go run main.go


# Conclusão dos Conceitos DevOps Aplicados na Plataforma

- Arquitetura cloud-native;

- CI/CD (Pipelines);

- Conteinerização;

- Infraestrutura como Código (IaC);

- Kubernetes (Infraestrutura);

- Microsserviços.
