cmake_minimum_required(VERSION 3.25)
project(ProjetoAssembly C)

set(CMAKE_C_STANDARD 11)

add_executable(ProjetoAssembly
        boot.asm
        Kernel.img
        README.md
        Video_roteiro.md
)

enable_language(ASM)