# Markdown link check performance

The validator prunes its existing excluded directories before traversing them. It checks the same visible Markdown documents in sorted order and preserves the local-link diagnostics.

On Intel macOS with Python 3.10, nine alternating runs with 2,000 synthetic entries in excluded directories took a median of 342.13 ms before and 120.15 ms after. Valid output matched and the validator rejected the same visible broken link. The production Markdown check, agent-catalog validation and Relay contract suite passed locally.
