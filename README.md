# **Microbiome Differential Analysis**

The primary aim of this work was to assess the comparative performance of commonly used differential abundance (DA) methods across a diverse range of 16S rRNA gene datasets. Given the nature of this study, the “correct” results were not known; the focus was on evaluating the similarity between tools.

This work builds upon the findings from the paper:\
*“Microbiome differential abundance methods produce different results across 38 datasets.”* [**Nearing, Douglas et al. Nature Communications.**](https://www.nature.com/articles/s41467-022-28034-z)

The resources (code and data) referenced in the paper are accessible via: 
- **Code Repository**: [GitHub](https://github.com/nearinj/Comparison_of_DA_microbiome_methods)
- **Raw Data (16S rRNA)**: [FigShare](https://figshare.com/articles/dataset/16S_rRNA_Microbiome_Datasets/14531724?file=27857901)

---

## **Introduction**

Overview of the project:

- **Context**: This project was conducted as a final project for the course STA426 in HS24.

- **Project Scope**: We chose a subset of tools and data set from the original study that seemed most interesting to cut down on computation time. That way we were able to add a simulated data set and compare the performance of the tools having a ground truth. For that we used the MIDASim tool.

---

## **Objectives**

Goals of the project:

- Recreate selected analyses from the original study.

- Simulate MIDASim datasets for later on comparison.

- Incorporate the MIDASim datasets for additional context.

- Compare and contrast outcomes with findings in the original paper.

---

## **Background**

Original study and its contributions to the field:

- The paper found that differential abundance testing methods find drastically different numbers and sets of significant ASVs.

- Since identifying differential abundant microbes is often a goal of microbiome studies and different tool yield different results it is of great interest to better understand those differences and work towards a consensus approach.

---

## **Dataset Overview**

- **Datasets Used**: Subsets of the 38 datasets and MIDASim datasets.

| Study Name | Environment | Condition/Topic | Sample Size | 16S Region | Median Depth | Description |
|----|----|----|----|----|----|----|
| ArcticFireSoils | Soil | Fires | 1465 | V4 | 6220 | Samples from Toronto and San Diego office spaces |
| ArcticTransects | Soil | Arctic | 2468 | V4 | 3272 | Water samples from Arctic lake and a watershed |
| art_scher | Human | RA | 59 | V4 | 65455 | Stool samples from rheumatoid arthritis patients |
| asd_son | Human | ASD | 102 | V1-V2 | 4781.5 | Stool samples from neurotypical and autistic subjects |
| Blueberry | Soil | Blueberry | 36 | V4-V5 | 7171.5 | Soil samples from blueberry agricultural sites |
| cdi_schubert | Human | C. diff | 103 | V4 | 6220 | Stool samples from Clostridioides difficile infections |
| crc_zeller | Human | CC | 136 | V4 | 4781.5 | Stool samples from colorectal cancer patients |
| edd_singh | Human | Inf | 46 | V1-V2 | 3272 | Stool samples from infection studies |
| hiv_noguerajulian | Human | HIV | 102 | V1-V2 | 6220 | Stool samples from HIV-positive subjects |
| ibd_papa | Human | IBD | 136 | V4 | 7171.5 | Stool samples from inflammatory bowel disease patients |
| MALL | Human | ALL | 136 | V4 | 6220 | Stool samples from pediatric acute lymphoblastic leukemia patients |
| ob_goodrich | Human | OB | 136 | V4 | 3272 | Stool samples from obese individuals |
| par_scheperjans | Human | Par | 136 | V4 | 4781.5 | Stool samples from Parkinson's disease patients |
| sw_sed_detender | Marine | Sediment | 102 | V4 | 6220 | Marine sediment samples from various regions |
| wood_plastic_kesy | Marine | Plastic | 36 | V4-V5 | 4781.5 | Marine plastic debris microbiomes |

- **Dataset Preprocessing**: The preprocessing was done like described in the original study.

---

## **Installation**

Here we give brief instructions for setting up the environment in case one wants to re create it:

1. Clone the repository.
   ```bash
   git clone https://github.com/hseifried/microbiome-differential-abundance_STA24.git
   ```
2. Unzip the Studies file.

3. Run the simulation.qmd

4. Run the code.qmd

---

## **Usage Instructions**

Instead of rerunning all the code we would recommend to read the rendered version of the report file (report.html)

---

## **Results**

This project largely confirms the findings of the original study: DNA analysis tools produce varying results, highlighting the need for researchers to report findings across multiple analysis options for robustness. Importantly, the variations observed do not undermine the reliability of 16S rRNA gene data, as consistent patterns can still be identified. Notably, our simulations align with the original study’s findings, demonstrating both the reliability of the simulations and the consistency of patterns despite tool-based differences. This reinforces the hypothesis that, even with variation, underlying patterns remain robust.

---

## **Challenges and Limitations**

While we could not identify clear criteria for selecting the most suitable tool for specific study types, this was neither the goal of the original study nor within the scope of our project. However, we are pleased to have supported the original findings and emphasized the importance of comparing different microbiome DA tools until a broader consensus on workflows is established.

---

## **Contributors**

**Hannah Seifried, Zoë Marolf and Maurin Widmer**

---

All references can be found in the reference file.
