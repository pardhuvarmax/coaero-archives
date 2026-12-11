# 11 · Research and Literature

## Purpose

Connect the archive to published research and to original, well-posed scientific questions.

## Status

No literature reviews or research entries yet. Only real, verifiable publications are cited.

## Coverage

- Papers and literature reviews
- Research questions and hypotheses
- Numerical methodology and computational modelling approaches
- Research areas: CFD, aerospace propulsion, hypersonics, HPC, GPU computing, multiphysics
- Open problems and research ideas
- Reproducibility investigations (re-implementing a published method and comparing)

## Epistemic labels

Every entry separates three kinds of statement, and each is labelled:

| Label | Meaning |
| --- | --- |
| **Published** | A finding reported in a cited source, with the claim attributed |
| **Interpretation** | My reading or synthesis of the literature |
| **Hypothesis** | An untested idea, with a proposed way to test it |

Results produced here are not "published findings" until they are in a public, citable form.

## Entry layout

One subdirectory per topic or study, each with a `README.md` containing:

- Research question and motivation
- Literature context (full citations; DOI or URL where available)
- Methodology
- Reproduction or experiment status, linking to [09](../09-experiments/README.md) or [08](../08-projects/README.md)
- Findings, limitations, open questions

## Standards

- Cite with enough detail to find the source (authors, title, venue, year, DOI).
- Never invent citations or paraphrase a source you have not read. Mark secondary citations.
- A reproduction states exactly what was matched and what was not, and quantifies the difference.
- Negative and inconclusive results are recorded.

## Connections

Questions arise from [04](../04-fluid-dynamics-and-cfd/README.md), [05](../05-aerospace-sciences/README.md) and [06](../06-high-performance-computing/README.md). Learning resources are in [12](../12-courses-and-learning-resources/README.md); data provenance in [13](../13-datasets-and-reference/README.md). The [root CITATION.cff](../CITATION.cff) covers citing this repository itself.

## Where to look

arXiv (physics.flu-dyn, physics.comp-ph, cs.DC, math.NA), AIAA and Journal of Computational Physics, Journal of Fluid Mechanics, Computers & Fluids, NASA Technical Reports Server (<https://ntrs.nasa.gov>), SC and IEEE HPC conference proceedings.

## Policy

**Papers and PDFs**

- **Link by default.** An entry holds the full citation (authors, title, venue, year, DOI or arXiv ID), your summary and its status. It does not hold the PDF.
- **Store a PDF only if its licence allows redistribution**, for example CC BY or a licence the publisher or arXiv version explicitly permits. Public-domain government reports (such as many NASA technical reports) are usually fine, but verify.
- A stored PDF goes in that entry's directory with its licence, source URL, retrieval date and SHA-256 checksum recorded in the entry README, and a row added to the root README's third-party table.
- Do not store paywalled or publisher-copyrighted PDFs, copies obtained through shadow libraries, or large collections of papers.
- Keep personal annotated copies outside the repository.

**Citation integrity**

- Cite only papers you have located and checked. Never invent or reconstruct a citation from memory without verifying it. Mark secondary citations.
- A summary says only what you have read. Do not present an unread paper, or a machine-generated summary, as understood.
- Quote sparingly and attribute. Otherwise paraphrase, and do not reproduce figures or tables from papers unless the licence allows it. Regenerate them from data instead.
- Label statements as **Published**, **Interpretation** or **Hypothesis**.

**Related material**

- Data from a paper goes in [13](../13-datasets-and-reference/README.md) with provenance.
- A reproduction is implemented in [08](../08-projects/README.md) or [09](../09-experiments/README.md), linked from the entry, and states exactly what matched and what did not.
- Textbooks are cited, never stored ([12](../12-courses-and-learning-resources/README.md)).
