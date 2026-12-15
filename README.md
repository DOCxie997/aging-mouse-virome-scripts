# Annotation scripts for the ageing mouse gut virome study

Four Perl scripts used for functional annotation in the manuscript
"Metagenomics Reveals Gut Microorganisms Differences In Mice Of Different Ages
And Sexes" (PLOS ONE, second revision). These scripts were previously supplied
only inside a Word file (File S2); they are provided here as individual,
reusable files.

## Scripts and usage

| Script | Function | Usage |
|---|---|---|
| `Ko.anno.pl` | KEGG KO / pathway annotation | `perl Ko.anno.pl kobas.anno.list outDir` |
| `Cazy.anno.pl` | CAZy family / class annotation | `perl Cazy.anno.pl cazy.out.ps FamInfo.txt prefix` |
| `Arg.anno.pl` | ARG annotation against SARG | `perl Arg.anno.pl blastp.m8.txt arg.anno.txt identity.cutoff output` |
| `Vfdb.anno.pl` | VFDB virulence-factor annotation | `perl Vfdb.anno.pl blast.M8.txt VFDB.anno.txt identity.cutoff output` |

## Dependencies

The scripts require the corresponding annotation database files as input
(KEGG `KEGG.K2ko.txt` and `ko-3level.txt`, CAZy `FamInfo.txt`, SARG
`arg.anno.txt`, VFDB `VFDB.anno.txt`). These licensed/reference database files
are not redistributed here; please obtain them from their respective providers.
Software versions and thresholds are given in the Methods section of the
manuscript.

## Data

The viral contigs and their taxonomic annotation are archived separately in
Zenodo (https://doi.org/10.5281/zenodo.25225264).

## Licence

MIT. See LICENSE.txt.
