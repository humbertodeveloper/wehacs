# Wehacs OS

**Wehacs OS** is a UNIX-like operating system written in Rust, targeting the ARM64 architecture (`aarch64`).
**Wehacs OS** é um sistema operacional UNIX-like escrito em Rust, focado na arquitetura ARM64 (`aarch64`).

---

## 🇺🇸 English Instructions

### Prerequisites
Before you begin, ensure you have the following installed:
1.  **Rust & Cargo**: [Install Rust](https://www.rust-lang.org/tools/install).
2.  **Rust Nightly** (Optional, currently using stable 2021): `rustup toolchain install nightly`.
3.  **Rust Cross-Compilation Target**:
    ```bash
    rustup target add aarch64-unknown-none
    ```
4.  **QEMU** (for emulation):
    -   macOS: `brew install qemu`
    -   Linux: `sudo apt install qemu-system-aarch64`
5.  **LLVM Tools** (for `rust-objcopy`):
    ```bash
    cargo install cargo-binutils
    rustup component add llvm-tools-preview
    ```

### How to Build
To compile the kernel:
```bash
./build_scripts/build.sh
```
This will create the kernel ELF in `target/aarch64-unknown-none/debug/kernel`.

### How to Run
To run the OS in QEMU:
```bash
./build_scripts/run.sh
```
Use `Ctrl+A`, then `X` to exit QEMU.

### Project Structure
-   `kernel/`: Source code for the OS kernel.
-   `build_scripts/`: Scripts to build and run the OS.
-   `SPEC.md`: Technical specifications for the project.

---

## 🇧🇷 Instruções em Português

### Pré-requisitos
Antes de começar, certifique-se de ter o seguinte instalado:
1.  **Rust & Cargo**: [Instalar Rust](https://www.rust-lang.org/tools/install).
2.  **Rust Nightly** (Opcional, atualmente usamos stable 2021): `rustup toolchain install nightly`.
3.  **Target para Compilação Cruzada**:
    ```bash
    rustup target add aarch64-unknown-none
    ```
4.  **QEMU** (para emulação):
    -   macOS: `brew install qemu`
    -   Linux: `sudo apt install qemu-system-aarch64`
5.  **Ferramentas LLVM** (para `rust-objcopy`):
    ```bash
    cargo install cargo-binutils
    rustup component add llvm-tools-preview
    ```

### Como Compilar
Para compilar o kernel:
```bash
./build_scripts/build.sh
```
Isso criará o ELF do kernel em `target/aarch64-unknown-none/debug/kernel`.

### Como Rodar
Para rodar o sistema operacional no QEMU:
```bash
./build_scripts/run.sh
```
Use `Ctrl+A`, depois `X` para sair do QEMU.

### Estrutura do Projeto
-   `kernel/`: Código fonte do kernel do OS.
-   `build_scripts/`: Scripts para compilar e rodar o OS.
-   `SPEC.md`: Especificações técnicas do projeto.
