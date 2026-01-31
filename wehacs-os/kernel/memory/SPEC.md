# Memory Management Specification

## Overview
Manages Physical and Virtual memory.

## 1. Physical Memory Manager (Frame Allocator)
-   **Method**: Bitmap or Free List.
-   **Input**: Memory Map from Device Tree (DTB) or Bootloader.
-   **Unit**: 4KB Pages.

## 2. Virtual Memory Manager (Paging)
-   **Mapping**: Map Physical Addresses to Virtual Addresses.
-   **Kernel Map**:
    -   Identity map kernel code/data? Or Higher Half?
    -   **Decision**: Start with Identity Mapping for simplicity in "Hello World", move to Higher Half later.

## 3. Heap Allocator
-   **Trait**: `GlobalAlloc`.
-   **Algorithm**: Linked List Allocator or Fixed-Size Block Allocator (Slab).
-   **Crate**: `linked_list_allocator` (commonly used).
