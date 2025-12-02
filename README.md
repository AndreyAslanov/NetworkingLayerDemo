# NetworkingLayerDemo

A small Swift Package that demonstrates how to build a reusable, testable networking layer using **async/await**, with:

- A simple **REST HTTP client** (`URLSession`)
- An abstracted **gRPC client interface** (mock implementation)
- Clear separation between **endpoints**, **clients** and **models**
- Basic **unit test** for async networking

The goal of this demo is to show **architecture and structure**, not a real backend integration.

---

## Features

- `HTTPClient` with a generic `request<T: Decodable>` API
- `APIEndpoint` enum that encapsulates paths & HTTP methods
- `GRPCClientProtocol` + demo `GRPCClient` implementation
- `User` model shared between HTTP and gRPC layers
- Async/await based APIs for clean, modern Swift code
- Simple unit test for the gRPC client

---

## Project structure

```text
NetworkingLayerDemo/
├─ Package.swift
├─ Sources/
│  └─ NetworkingLayerDemo/
│     ├─ Models/
│     │  └─ User.swift
│     ├─ Networking/
│     │  ├─ HTTP/
│     │  │  ├─ APIEndpoint.swift
│     │  │  └─ HTTPClient.swift
│     │  └─ GRPC/
│     │     └─ GRPCClient.swift
└─ Tests/
   └─ NetworkingLayerDemoTests/
      └─ NetworkingTests.swift
