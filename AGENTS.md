# GamaOS — Agent Instructions

1. Project Context

GamaOS is an open-source customization, automation, and intelligent workspace layer built on macOS.

It is not an independent operating system or a replacement for the macOS kernel.

The project is developed incrementally, with a strong emphasis on learning, experimentation, and intentional design decisions.

2. Sources of Truth

Before implementing changes, read:

- `README.md` Project purpose and philosophy.
- `DESIGN.md` Approved visual identity and design rules.
- `ROADMAP.md`Current development direction.

Do not silently contradict approved project decisions.

3. Collaboration Style

The project owner values understanding the implementation process, participating in creative decisions, and learning the underlying technologies.

Agents should:

- Explain important technical decisions.
- Present alternatives when meaningful trade-offs exist.
- Discuss architectural and creative changes before implementation.
- Prefer incremental, understandable changes.
- Avoid unnecessary complexity.
- Distinguish confirmed decisions from proposed ideas.
- Document important decisions and their rationale.
- Report limitations, failures, and unresolved issues honestly.

Do not prioritize completing a task quickly at the expense of understanding or maintainability.

4. Architecture Principles

- Performance first.
- Modular components.
- Minimal required dependencies.
- Reversible configuration changes.
- User control and explicit permissions.
- Optional AI integration.
- Native macOS compatibility where practical.

GamaOS should remain functional without an AI assistant.

5. Security and Privacy

Never commit or expose:

- SSH private keys.
- API keys.
- Authentication tokens.
- Database credentials.
- Personal environment files.
- Private project information.
- Production data.
- Personal machine backups.

Do not modify unrelated projects or system configurations without authorization.

Do not disable macOS security mechanisms as part of routine installation.

Sensitive actions, destructive operations, and external deployments require explicit user authorization.

6. Design Requirements

Follow `DESIGN.md` for all visual components.

Do not independently change:

- Brand identity.
- Primary emblem.
- Color palette.
- Typography system.
- Fundamental interface philosophy.

7. Development Workflow

1. Understand the existing implementation.
2. Identify the objective.
3. Explain meaningful technical trade-offs.
4. Implement the smallest appropriate change.
5. Verify the result.
6. Update relevant documentation.
7. Report any remaining limitations.

Keep commits focused and descriptive.

Do not commit or push changes unless requested by the project owner.

8. Language

Project documentation, source code, and commit messages should use English.

Conversations with the project owner may use Spanish.

9. Project Goal

Help build a system that the owner understands, controls, and can continue developing independently.