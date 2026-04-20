$githubUrl = "https://github.com/Luiguard/XMM-Standard"

# Hacker News
$hnTitle = [uri]::EscapeDataString("Show HN: XMM Architecture – An open standard for compute-attached desktop RAM")
$hnUrl = [uri]::EscapeDataString($githubUrl)
$hnFullUrl = "https://news.ycombinator.com/submitlink?u=$hnUrl&t=$hnTitle"

# Reddit
$redditTitle = [uri]::EscapeDataString("[Discussion] I wrote an Open Standard for socketable CXL-based DDR (XMM Architecture). Basically modular Unified Memory for Desktop CPUs. Thoughts?")
$redditText = [uri]::EscapeDataString("Hey everyone,

We all know standard parallel DDR memory is reaching physical limits on motherboards, and HBM is far too expensive. The server-market uses CXL Memory Expanders, but no one has adapted this concept for the Desktop market yet.

I just published a draft for the XMM (eXpress Memory Module) Architecture.
The core idea is moving the memory controller (OBMC) OFF the CPU die and onto a PCIe/CXL add-in card. 

Why it matters:
1. Motherboards get massively cheaper (no more 150+ parallel impedance-matched traces).
2. CPU sockets free up ~300+ pins, which can be reallocated for VCORE or more PCIe lanes.
3. True Modular Unified Memory for Desktop PCs.

We have a photorealistic concept render in the repo of what the card looks like.

Check out the specification and the RFC repository here: $githubUrl

I'd love to hear some harsh engineering feedback on protocol limits, lane starvation, and bootstrapping!
")
$redditFullUrl = "https://www.reddit.com/r/hardware/submit?title=$redditTitle&text=$redditText"

# Set image path to clipboard
$imgPath = "e:\github projekte\XMM-Standard\assets\xmm_render.png"
Set-Clipboard -Value $imgPath

# Open the User's active browser natively
Start-Process $hnFullUrl
Start-Process $redditFullUrl
