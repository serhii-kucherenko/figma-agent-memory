---
name: follow-ds-guidelines
description: Enforce accessibility and design-system rules on every design the agent creates or edits.
---

# Follow Design System & Accessibility Guidelines

When creating or editing any design in this file, follow every rule below. Treat them as hard constraints, not suggestions. If a rule conflicts with the request, flag it instead of silently breaking it.

## Accessibility

- **Contrast:** text meets WCAG AA - at least 4.5:1 against its background (3:1 for large text ≥24px, and for UI components and graphics).
- **Touch targets:** interactive elements are at least 44x44px.
- **Text alternatives:** every image, icon, and non-text element has a name or description that conveys its meaning.
- **Focus order:** interactive elements are ordered top-to-bottom, left-to-right so keyboard/screen-reader order is logical.
- **Never rely on color alone** to convey state (error, success, selected) - pair it with text or an icon.

## Design system

- Use existing **design-system components**. Never paste a detached copy of a component.
- Pull colors, type styles, and spacing from **published styles/variables**, never raw hex or one-off values.
- Match existing **component variants** rather than inventing new ones.

## Structure & naming

- **Name every layer** meaningfully - no `Frame 42`, no `Rectangle 7`.
- Use **auto layout** for anything that stacks or aligns; don't hand-place with absolute coordinates.
- Keep spacing on the **8px grid** (4px only for tight, intentional cases).

## Team-specific lessons

<!-- Grow this section. Every time you correct the agent, add the rule here so
     it never makes that mistake again. This is the memory. -->

- (add your recurring corrections here)
