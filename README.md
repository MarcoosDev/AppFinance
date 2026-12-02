# App Financeiro

Projeto pessoal desenvolvido com Flutter e Dart para praticar o desenvolvimento de aplicativos mobile e auxiliar na organização das finanças pessoais.

## Objetivo

Permitir acompanhar ganhos, gastos e o saldo atual, além de oferecer uma visão clara da situação financeira e facilitar o planejamento de metas e despesas futuras.

## Funcionalidades atuais

- Tela inicial com informações do usuário e saldo;
- Registro de ganhos e gastos por meio de teclado numérico;
- Atualização do saldo em memória;
- Navegação entre tela inicial, ganhos, gastos e configurações;
- Personalização do tema com seis opções de cores;
- Seleção de diferentes visualizações no dashboard;
- Interface preparada para visualização em diferentes tamanhos de tela;
- Feedback visual com transições e animações;
- Suporte a formatação monetária brasileira.

## Funcionalidades planejadas

- Histórico de lançamentos financeiros;
- Classificação de ganhos e gastos por categorias;
- Visualização dos dados por período;
- Gestão de metas financeiras;
- Contas, cartões e carteiras;
- Orçamento mensal;
- Alertas e notificações;
- Previsões de saldo;
- Dashboard financeiro completo;
- Persistência local dos dados;
- Backup, restauração e exportação;
- Conta, segurança e sincronização;
- Configurações de idioma e acessibilidade.

## Estado atual

O projeto está em desenvolvimento.

A interface principal, as telas de ganhos e gastos, o sistema de navegação e a personalização de temas já estão implementados. Os valores são manipulados em memória por meio do modelo de usuário e ainda não são armazenados permanentemente.

## Tecnologias

- Flutter;
- Dart;
- `go_router`;
- `intl`;
- `flutter_svg`;
- `flutter_lints`;
- Google Fonts locais;
- Material Design.

## Tema

O aplicativo permite alterar as cores principais pela tela de configurações.

Temas disponíveis:

- Vermelho;
- Verde;
- Amarelo;
- Azul;
- Rosa;
- Roxo.

A implementação utiliza `ThemeApp`, `ValueNotifier` e `ColorTheme` para aplicar as cores aos fundos, textos, ícones e controles da interface.

## Estrutura principal

- `lib/main.dart`: inicialização do aplicativo;
- `lib/routes/app_routes.dart`: configuração das rotas;
- `lib/models/user_model.dart`: dados e operações de saldo do usuário;
- `lib/config/app_colors.dart`: paleta e gerenciamento dos temas;
- `lib/config/enum_colors.dart`: opções de temas;
- `lib/screens/home`: tela inicial e dashboard;
- `lib/screens/movements`: telas de ganhos e gastos;
- `lib/screens/settings`: tela e opções de configurações.

## Dependências

- `go_router`: navegação declarativa;
- `intl`: formatação de valores monetários;
- `flutter_svg`: carregamento de arquivos SVG;
- `cupertino_icons`: ícones adicionais;
- `flutter_lints`: regras de análise de código.

## Capturas de tela

### Tela inicial

![Tela inicial do App Financeiro](docs/images/print_home_page.png)

### Dashboard

![Demonstração do dashboard](docs/gif/animacao_dashboard.gif)

## Executar o projeto

Certifique-se de ter o Flutter configurado no ambiente.

```bash
flutter pub get
flutter run
```

Para executar em uma plataforma específica:

```bash
flutter run -d windows
flutter run -d android
flutter run -d chrome
```

## Análise e testes

```bash
flutter analyze
flutter test
```

## Licença

Este projeto está licenciado sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais informações.

Copyright (c) 2026 Marcos Vinicius.

## Licenças de terceiros

O código original está sob a licença MIT. As fontes incluídas no projeto possuem licenças próprias e devem ser usadas conforme os termos definidos pelos respectivos autores e distribuições.

Fontes utilizadas:

- Coiny;
- Prompt;
- Mukta Malar;
- Noto Sans Cypriot;
- Titan One.

**Tarefa concluída:** Entreguei apenas o texto atualizado sugerido para o README, em português, sem comentários adicionais.