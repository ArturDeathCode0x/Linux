# Inicialização do Computador e Arquitetura do Sistema Operacional

**Autor:** DeathCode  
**Área de estudo:** Introdução a Sistemas Computacionais / Sistemas Operacionais  
**Temas:** Firmware BIOS/UEFI, MBR/GPT, Bootloader, Kernel, User Space e Kernel Space

Este material reúne dois diagramas de estudo: o fluxo simplificado de inicialização de um computador (*boot process*) e a separação entre espaço de usuário, espaço do kernel e hardware.

---

## 1. Processo de inicialização (Boot)

O *boot* é o processo que acontece quando o computador é ligado. O firmware inicia a plataforma, verifica e prepara componentes básicos e localiza um caminho para iniciar o sistema operacional.

### Etapas representadas no diagrama

1. **Firmware — BIOS/UEFI**
   - É o firmware executado no início da inicialização.
   - Realiza a inicialização básica da plataforma e verifica/prepara componentes de hardware.
   - BIOS e UEFI são padrões/ambientes de firmware diferentes; UEFI é o modelo moderno mais comum.

2. **Estrutura de particionamento — MBR/GPT**
   - MBR (*Master Boot Record*) e GPT (*GUID Partition Table*) são esquemas relacionados à organização do disco.
   - Eles armazenam informações sobre partições e ajudam o processo de inicialização a localizar os dados necessários.
   - Em sistemas UEFI, normalmente é utilizada uma tabela GPT e uma partição de sistema EFI (ESP), de onde o firmware pode carregar um executável EFI.

3. **Bootloader**
   - É o programa responsável por dar continuidade ao processo de inicialização.
   - Pode apresentar opções de inicialização e carregar o kernel do sistema operacional.
   - Exemplos: GRUB e Windows Boot Manager.

4. **Sistema operacional**
   - O bootloader carrega o kernel.
   - O kernel inicializa recursos essenciais, gerencia memória e processos e prepara os serviços necessários.
   - Em seguida, os componentes de inicialização do sistema disponibilizam os serviços e a interface para o usuário.

### Fluxo simplificado

```text
Ligar o computador
       |
       v
Firmware (BIOS/UEFI)
       |
       v
Localização do ambiente de boot
(MBR ou GPT/partição EFI, conforme o modo)
       |
       v
Bootloader
       |
       v
Kernel do sistema operacional
       |
       v
Serviços e ambiente do usuário
```

> **Nota técnica:** o desenho apresenta Firmware → MBR/GPT → Bootloader → Sistema Operacional como uma sequência didática. Na prática, MBR e GPT são estruturas de particionamento, não uma etapa executável universal. O caminho exato depende do modo BIOS/UEFI, do esquema do disco e da configuração do sistema.

---

## 2. Arquitetura do Sistema Operacional: User Space e Kernel Space

O segundo diagrama apresenta uma separação importante dos sistemas operacionais: o espaço de usuário (*User Space*) e o espaço do kernel (*Kernel Space*).

### User Space (espaço de usuário)

É a área em que aplicações e processos comuns são executados, normalmente com permissões restritas.

Exemplos representados no diagrama:
- Aplicações.
- Processos do usuário.
- Bibliotecas de suporte.

Uma aplicação não deve acessar diretamente recursos privilegiados do hardware. Para solicitar serviços protegidos, utiliza interfaces disponibilizadas pelo sistema operacional.

### System Call API (chamadas de sistema)

As chamadas de sistema são a interface controlada entre programas em User Space e os serviços do kernel.

Exemplos de operações:
- `open`: solicitar a abertura de um arquivo ou recurso.
- `read`: solicitar a leitura de dados.
- `write`: solicitar a escrita de dados.
- `ioctl`: solicitar uma operação específica de controle de dispositivo ou recurso.

Essas chamadas permitem que o kernel valide e execute operações privilegiadas conforme as permissões e regras do sistema.

### Kernel Space (espaço do kernel)

É a área privilegiada em que o kernel executa. Entre suas responsabilidades estão:
- Gerenciamento de processos e escalonamento.
- Gerenciamento de memória.
- Sistemas de arquivos.
- Comunicação com dispositivos por meio de drivers.
- Controle de acesso a recursos e operações privilegiadas.

### Hardware

É a parte física do computador, incluindo:
- CPU.
- Memória.
- Dispositivos e controladores.

O kernel coordena o acesso aos recursos de hardware. O diagrama ilustra essa relação de forma conceitual.

### Fluxo simplificado

```text
USER SPACE
Aplicações | Processos | Bibliotecas
                  |
                  v
       Chamadas de sistema (System Calls)
                  |
                  v
KERNEL SPACE
Kernel: processos, memória, arquivos, drivers
                  |
                  v
HARDWARE
CPU | Memória | Dispositivos
```

---

## 3. Comparação: User Space x Kernel Space

| Característica | User Space | Kernel Space |
|---|---|---|
| Execução | Aplicações e processos | Código do kernel |
| Privilégios | Restritos | Elevados |
| Acesso ao hardware | Indireto e controlado | Gerenciado pelo kernel |
| Exemplos | Navegador, editor, terminal | Gerenciador de memória, drivers, escalonador |
| Comunicação | Solicita serviços por chamadas de sistema | Recebe, valida e executa solicitações |

---

## 4. Relação entre os dois diagramas

O primeiro diagrama explica como o computador chega ao ponto de carregar o sistema operacional. O segundo mostra, em nível conceitual, como o sistema operacional organiza a execução de aplicações e o acesso aos recursos depois que o kernel está ativo.

Em resumo:

- O processo de boot prepara e inicia o sistema operacional.
- O bootloader carrega o kernel.
- O kernel passa a gerenciar os recursos do computador.
- As aplicações executam no User Space.
- As chamadas de sistema permitem solicitar serviços ao Kernel Space.

---

## 5. Conclusão

O estudo do processo de inicialização e da arquitetura interna do sistema operacional ajuda a compreender como software e hardware trabalham juntos. Firmware, estrutura de particionamento, bootloader e kernel participam de etapas diferentes da inicialização. Depois que o sistema está em execução, a separação entre User Space e Kernel Space contribui para organizar privilégios, proteger recursos e controlar o acesso ao hardware.

Esses fundamentos são importantes para estudos de sistemas computacionais, administração Linux e segurança da informação.

---

## 6. Diagramas utilizados

- [Processo de Boot](diagramas/processo-de-boot.png)
- [User Space, Kernel Space e Hardware](diagramas/user-space-kernel-hardware.png)
