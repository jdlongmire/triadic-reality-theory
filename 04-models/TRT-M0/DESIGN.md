# WP-G2-1 | Alternating two-contact reader

Submitted 25 December 2026. JD approved the design 26 December 2026. WO-TRT-CON-20261225-01. This finite classical fragment tests a conditional contract. No claim of empirical validation, general quantum compatibility or derivation of probabilities is made.

## Physical setup and assumptions

A selector connects a single input to one of two independently set, stable contacts. The two contact levels are prepared before the run. A sample clock alternates the selector after each proposed read. The recorded bit refers to the named contact in that preparation. Two successive readings of a panel set low on the left and high on the right therefore yield different readings even though the contacts themselves remain fixed. This is the operational effect of changing the selector.

The ideal switch levels, perfect thresholding, noninvasive sampling, initial selector setting and reliable alternating clock are imported engineering assumptions. They define an illustrative instrument. They supply no Born weights. A different preparation, drifting contacts or a change of wiring requires a new run. The example cannot adjudicate TO-2 through TO-6.

## Types and interpretation

| Sort | Finite construction or run convention |
|---|---|
| Address, level | Two Boolean values each |
| Q | Two contact settings and one active address, eight states |
| E | Requested address and proposed reading, four events |
| Rec | Address and recorded bit, four records |
| Syntax | Four tagged atoms, one per address and bit. Encoding preserves both fields. |
| Model | Four independent truth flags, 16 valuations. Satisfaction looks up the flag for the encoded atom. |
| H | Arbitrary finite lists over the four-record alphabet. A raw history can contain conflicting reports. Membership checks forget order and multiplicity. |

An admitted valuation assigns exactly one level per address. This is a classical realization of the filter on a finite domain. For each address, Interp requires the valuation to affirm the prepared contact level. The relation is evaluated against the wiring and preparation alone. It can hold for several raw valuations. The classical filter then selects the unique faithful assignment in this ideal instance. The general contract imposes no such uniqueness. Neither the selector nor the observed report supplies a truth flag. The two selector states share an interpretation of the contacts.

## Transition, compatibility and failure

A bare transition requires the requested address to equal the active address. It appends the proposed report and toggles the selector, leaving the two contacts unchanged. Raw transitions deliberately permit a faulty report. Physical execution requires both this routing rule and the contract's admission predicate. The latter requires one admitted valuation compatible with the preparation, earlier records and proposed report. It never calls the transition or its intended conclusion. Admission alone does not enforce routing.

All readings concern one fixed panel. Observations at different addresses can coexist. At a repeated address incompatible levels conflict. A read can be true yet out of sequence. For example, immediately repeating a correct left reading violates routing after a left read. An incorrect first left reading satisfies routing and can be logically consistent in isolation yet disagrees with the preparation. A third raw read contradicting the first at the same contact tests the need for admission. These distinctions delimit the classical context rule. They make no assertion about joint assignments for incompatible quantum observables.

For NT-3 test address-sensitive records, a collision under erasing the address, and rejection of a conflicting report at the same address. For NT-4 test fixed-output and fixed-selector replacements against both a mixed preparation and its reverse. Check addresses as well as readings because equal contacts can hide a stuck selector. Keep the original controls intact.

## Implementation boundary

Use the pinned [v0.2 contract](../trt2/foundations/typed-ontology-contract-v0.1.md) and its explicit syntax interface. New candidate modules belong here and the audit belongs in 08-validation. The captured source and 90-archive manifest stay byte-identical. See the [proof and control guide](README.md) for instance evidence pending independent review. No register or status change follows from this proposal.

Human-Curated, AI-Enabled (HCAE)
