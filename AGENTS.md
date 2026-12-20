## Project Overview

This project is a disassembly of the US version of Super Mario World.

Its purpose is to progressively add semantic information to the original raw disassembly: labels, WRAM variable names, constants, structs, and comments.

**The compiled ROM must always remain byte-for-byte identical to the original ROM.** Its expected SHA-256 hash is recorded in the Makefile.

Read `README.md` for additional project information, including project-specific conventions and pointers. If instructions in `AGENTS.md` conflict with those in `README.md`, `AGENTS.md` takes precedence.

## Build and Validation

- `make all` builds the ROM object.
- `watch.sh` runs the build in watch mode.
- After changes that could affect the assembled ROM, run `make all` and confirm that the SHA-256 check passes.
- An assembler success message alone does not guarantee binary identity.

## Fundamental Rules

This is a semantic annotation project, not a ROM modification project.

Do not change original instructions, opcodes, operands, data, or their order. Changes must be limited to semantic annotations and non-functional assembly organization, including labels, WRAM names, constants, structs, and comments.

Never introduce behavioral changes, even if they appear to fix bugs or improve the original code. When in doubt, verify binary identity rather than making assumptions.

## Bank File Organization

Files named `bank_XX.asm` must preserve the original ROM memory order. Instructions and data must appear in the same order as their corresponding ROM addresses.

For example, `$008000` must appear before `$008079`.

Never reorder or relocate code or data for readability or logical grouping.

## ROM Labels

Use `snake_case_XXXXXX` labels, where the suffix is the six-digit hexadecimal ROM address.

- Keep names concise enough to fit comfortably in instruction lines with comments.
- Uppercase letters are permitted for acronyms and established abbreviations (e.g. `reset_WRAM_008079`, `buffer_OAM_008123`, `goto_OW_008456`).
- When followed by a comment, leave at least one space between the label and `;`.
- Prefer descriptive names without unnecessary verbosity.

### Branch Sublabels

For branch targets inside the current routine, prefer dotted sublabels with the ROM address suffix when possible. Use standalone labels when targets are shared, externally referenced, or dotted sublabels would reduce clarity. Dotted sublabels should also omit the `:` after it. For example:

```asm
my_label_02842A:
    CPX.b #$01
    BNE .CODE_028433                        ;$02842C |
    STZ.b SpriteLock_9D                     ;$02842E |
    STZ.w PlayerIsFrozen_13FB               ;$028430 |
.my_sublabel_028433
    LDA.b #$B0
```

Do not use dotted labels for new `JSR/JSL` targets. Humans may occasionally use them, but agents should not. If an agent encounters an existing dotted `JSR/JSL` target, preserve it unless it causes compilation issues.

## WRAM Labels

Use `CamelCase_XXXX`, with a hexadecimal address suffix of 2, 4, or 5 digits, as appropriate.

WRAM labels should make both the meaning and address of memory accesses immediately recognizable in `bank_XX.asm` files.

- Prefer existing labels over creating duplicates.
- Some labels intentionally refer to the same address because they describe different meanings or uses. Do not add another label for an existing WRAM address unless explicitly requested.
- Do not rename, remove, or otherwise modify existing WRAM labels unless explicitly requested.
- Scratch WRAM `$00`–`$0F` is intentionally used without labels. Do not introduce labels for these addresses.
- All other WRAM addresses should have appropriate labels, but agents must not introduce new WRAM labels. Use existing labels, but don’t create new ones without permission.

### Constants

Some WRAM addresses have associated `!ConstantValues_XX` constants that provide semantic meaning to their values. Reuse existing constants and follow the established naming convention when defining new ones.

## Instruction Address Comments

Every instruction must have a comment containing its actual ROM PC, formatted as:

`;$008000 |`

The address must use six hexadecimal digits and be followed by a space and `|`.

The comment is mandatory even when an instruction immediately follows a label. In that case, it must be aligned with the semicolon at column 45 and the comments of the following lines.

Maintain consistent alignment with surrounding code. eg.:

```asm
handle_off_yoshi_01EE61:
    LDA.w SpriteAnimation_1602,X            ;$01EE61 |
    PHA                                     ;$01EE64 |
.sublabel_01EE65                            ;        | this one without the hex because it is a label
    LDY.w SpriteTurnTimer_15AC,X            ;$01EE65 |
```

## Comments and Formatting

Comments may appear at the beginning of a line, after labels, or after instructions.

Prefer comments that:
- Start with a lowercase letter.
- End without a period.
- Explain purpose, behavior, inputs, outputs, or side effects.
- Avoid restating the obvious or introducing unverified assumptions.

Keep comments concise and informative.

### Comment Walls

Comment walls are readability aids, not strict structural rules. For branches, a new nesting level may start with `\` and close with `/` immediately before the branch target being skipped.

Agents must not create new comment walls; leave that to humans. When editing existing code, preserve the existing comment wall structure whenever possible. The previous wall rule is only a guide for preserving existing ones.

### Abbreviations

The abbreviation list in `README.md` is not exhaustive and may be outdated. Follow established usage in the code and avoid introducing abbreviations that do not already appear in the project.

## Working Guidelines

- Inspect surrounding code before making changes.
- Follow established naming and formatting conventions.
- Do not rename labels merely for stylistic preference.
- Do not invent semantic meanings without sufficient evidence.
- Preserve existing address annotations and verify their accuracy.
- Avoid unrelated modifications and unnecessary formatting changes.

## Priority Order

1. Preserve the original ROM binary.
2. Preserve ROM memory order and instruction/data placement.
3. Preserve established labels and naming conventions.
4. Maintain consistent formatting and comments.
5. Improve semantic clarity.

Binary fidelity and original memory layout always take precedence over readability.