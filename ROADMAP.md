<div class="header">

<div class="page-header-icon undefined">

<img src="https://app.notion.com/icons/list_purple.svg" class="icon notion-static-icon" />

</div>

# Roadmap for running code

</div>

<div class="page-body">

## Step 1. Data Curation and Processing

<table id="27344906-035d-810a-9aaa-cb38fd99bbb3" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="27344906-035d-812a-acf1-df5860001016" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">Step</th>
<th id="S~WX" class="simple-table-header-color simple-table-header" style="width: 179.504638671875px">Script Name</th>
<th id="rZMd" class="simple-table-header-color simple-table-header" style="width: 244.82872009277344px">Description</th>
<th id="V?HP" class="simple-table-header-color simple-table-header">Run location</th>
<th id="TmAw" class="simple-table-header-color simple-table-header" style="width: 372.70001220703125px">Dependencies</th>
<th id="Nyhg" class="simple-table-header-color simple-table-header" style="width: 432.95001220703125px">Output</th>
</tr>
</thead>
<tbody>
<tr id="27344906-035d-81cb-ba7a-d287059c3a50" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">1</th>
<td id="S~WX" style="width: 179.504638671875px"><code>parse_validation.R</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Pare warnings + errors from CuBIDS validation</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px"></td>
<td id="Nyhg" style="width: 432.95001220703125px">v0_codes_by_mod.csv<br />
<br />
v0_SIDECAR_KEY_RECOMMENDED_subCodes_by_mod.csv<br />
</td>
</tr>
<tr id="27344906-035d-81d2-8529-d0357c2a0d5a" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">2</th>
<td id="S~WX" style="width: 179.504638671875px"><code>compare_CuBIDS_22q_PNC.R</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Compare CuBIDS groups between 22q and PNC datasets</td>
<td id="V?HP">Local</td>
<td id="TmAw" style="width: 372.70001220703125px"></td>
<td id="Nyhg" style="width: 432.95001220703125px">*_22q_vs_PNC_CuBIDS.csv</td>
</tr>
<tr id="27344906-035d-8197-928a-c4dce40f7768" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">3</th>
<td id="S~WX" style="width: 179.504638671875px"><code>babs_fmriprep_anat-25-0-0.yaml</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Config file to run <strong>fmriprep_anat</strong> via BABS on 22q</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px">BABS + dependencies via <code>environment_hpc.yml</code></td>
<td id="Nyhg" style="width: 432.95001220703125px">Pre-processed structural data</td>
</tr>
<tr id="27344906-035d-817d-9ae6-e62232205bce" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">4</th>
<td id="S~WX" style="width: 179.504638671875px"><code>babs_freesurfer-post-0-1-2.yaml</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Config file to run <strong>freesurfer-post</strong> via BABS on 22q</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px">BABS + dependencies via <code>environment_hpc.yml</code></td>
<td id="Nyhg" style="width: 432.95001220703125px">Post-processed structural data</td>
</tr>
<tr id="27344906-035d-81c8-9a28-d34e0dfd3938" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">5</th>
<td id="S~WX" style="width: 179.504638671875px"><code>babs_fmriprep_func-25-0-0.yaml</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Config file to run <strong>fmriprep_func</strong> via BABS on 22q</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px">BABS + dependencies via <code>environment_hpc.yml</code></td>
<td id="Nyhg" style="width: 432.95001220703125px">Pre-processed functional data</td>
</tr>
<tr id="27344906-035d-81c7-a3a8-f3a9b3418546" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">6</th>
<td id="S~WX" style="width: 179.504638671875px"><code>babs_xcpd-0-10-6.yaml</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Config file to run <strong>xcp-d</strong> via BABS on 22q</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px">BABS + dependencies via <code>environment_hpc.yml</code></td>
<td id="Nyhg" style="width: 432.95001220703125px">Post-processed functional data</td>
</tr>
<tr id="2a444906-035d-801a-8f05-d6780c657647" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">7</th>
<td id="S~WX" style="width: 179.504638671875px"><code>unzip_files_keep_dir.sh</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Extract needed files from ephemeral clone</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px"></td>
<td id="Nyhg" style="width: 432.95001220703125px">Needed files from dataset</td>
</tr>
<tr id="2a444906-035d-8010-b14c-de784e6f537b" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">8</th>
<td id="S~WX" style="width: 179.504638671875px"><code>extract_files_from_datalad.sh</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Extract needed files from datalad</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px"></td>
<td id="Nyhg" style="width: 432.95001220703125px">Needed files from dataset</td>
</tr>
<tr id="2a444906-035d-80fb-b4aa-c3a5b5f6f7df" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">9</th>
<td id="S~WX" style="width: 179.504638671875px"><code>stage_symlinks.py</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Stage symlinks for running pNet:<br />
<code>python stage_symlinks.py \ --root /cbica/projects/bbl_22q/data/22q_xcpd_extracted \ --stage-out /cbica/projects/bbl_22q/analysis/pfn/pnet_inputs/22q_pnet_stage_symlinks \ --scans-out /cbica/projects/bbl_22q/analysis/pfn/pnet_inputs/22q_pnet_stage_symlinks/Scan_List.txt \ --group subject</code></td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px"></td>
<td id="Nyhg" style="width: 432.95001220703125px">Symlinks to scans organized by subject and txt file of symlink paths</td>
</tr>
<tr id="2a444906-035d-8000-805d-e0b8e25dae1b" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">10</th>
<td id="S~WX" style="width: 179.504638671875px"><code>config_22q.toml</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Config file to run <strong>pNet</strong> on 22q</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px">pNet + dependencies via <code>environment_pnet.yml</code></td>
<td id="Nyhg" style="width: 432.95001220703125px"><mark class="highlight-default_background" data-notion-highlight="default_background">FN.mat per</mark> subject</td>
</tr>
<tr id="2a444906-035d-80bd-a651-c0766aadf5b7" dir="ltr">
<th id="dk:L" class="simple-table-header-color simple-table-header" style="width: 50.9953727722168px">11</th>
<td id="S~WX" style="width: 179.504638671875px"><code>config_PNC.toml</code></td>
<td id="rZMd" style="width: 244.82872009277344px">Config file to run <strong>pNet</strong> on PNC</td>
<td id="V?HP">CUBIC</td>
<td id="TmAw" style="width: 372.70001220703125px">pNet + dependencies via <code>environment_pnet.yml</code></td>
<td id="Nyhg" style="width: 432.95001220703125px"><mark class="highlight-default_background" data-notion-highlight="default_background">FN.mat p</mark>er subject</td>
</tr>
</tbody>
</table>

## Step 2. Quality Control / Demographics

<table id="2a444906-035d-80bd-a234-cd0fc385a707" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="2a444906-035d-8020-88cb-e477fe7b0e8f" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">Step</th>
<th id="worK" class="simple-table-header-color simple-table-header" style="width: 179.12655639648438px">Script Name</th>
<th id="yKpc" class="simple-table-header-color simple-table-header" style="width: 246.30401611328125px">Description</th>
<th id="Eknh" class="simple-table-header-color simple-table-header">Run location</th>
<th id="}JDa" class="simple-table-header-color simple-table-header" style="width: 372.9750061035156px">Dependencies</th>
<th id="Elss" class="simple-table-header-color simple-table-header" style="width: 432.9750061035156px">Output</th>
</tr>
</thead>
<tbody>
<tr id="2a444906-035d-8045-ac23-d0c6fb430c27" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">1</th>
<td id="worK" style="width: 179.12655639648438px"><code>median_fd_from_xcpd.py</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Calculate median FD for idemo and rest scans separately, as well as concantenated:<br />
<code>python median_fd_from_xcpd.py \ --base /cbica/projects/bbl_22q/data/PNC_xcpd_extracted/xcpd \ --out /cbica/projects/bbl_22q/data/PNC_xcpd_extracted/PNC_median_fd_summary.csv</code></td>
<td id="Eknh">CUBIC</td>
<td id="}JDa" style="width: 372.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">*task-idemo_*motion.tsv +<br />
*task-rest_*motion.tsv</mark></td>
<td id="Elss" style="width: 432.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">22q_median_fd_summary.csv<br />
PN</mark>C_median_fd_summary.csv</td>
</tr>
<tr id="2a444906-035d-80dd-b99e-f3de17bb7e96" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">2</th>
<td id="worK" style="width: 179.12655639648438px"><code>Get_motion_dists_22q_PNC.Rmd</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Visualize motion distribution for 22q and PNC</td>
<td id="Eknh">Local</td>
<td id="}JDa" style="width: 372.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">22q_median_fd_summary.csv +<br />
PNC_median_fd_summary.csv</mark></td>
<td id="Elss" style="width: 432.9750061035156px">PNC + 22q distribution histograms of motion stats</td>
</tr>
<tr id="2a544906-035d-80da-b5eb-f80c488af657" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">3</th>
<td id="worK" style="width: 179.12655639648438px"><code>demographics_22q_median-FD.Rmd</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Get and visualize demographics and age-filtered motion stats for 22q</td>
<td id="Eknh">Local</td>
<td id="}JDa" style="width: 372.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">subject_scrubbed.csv +<br />
22q_scan_dates.csv +<br />
22q_median_fd_summary.csv</mark></td>
<td id="Elss" style="width: 432.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">demo_22q.csv<br />
<br />
+ 22q distribution histograms of age + mot</mark>ion stats filtered by age</td>
</tr>
<tr id="2a544906-035d-8065-bbb7-ff1e99ccbd01" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">4</th>
<td id="worK" style="width: 179.12655639648438px"><code>demographics_PNC_median-FD.Rmd</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Get and visualize demographics and age-filtered motion stats for PNC</td>
<td id="Eknh">Local</td>
<td id="}JDa" style="width: 372.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">study-PNC_desc-participants.tsv +<br />
PNC_median_fd_summary.csv</mark></td>
<td id="Elss" style="width: 432.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">demo_PNC.csv<br />
<br />
+ PNC distribution histograms of age</mark> + motion stats filtered by age</td>
</tr>
<tr id="3b444906-035d-80b0-be45-eb598a5b8b65" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">5</th>
<td id="worK" style="width: 179.12655639648438px"><code>euler_from_fs_post.py</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Get Euler number per T1 for PNC and 22q (run separately- toggle pattern based on cohort):<br />
<code>python euler_from_fs_post.py \ /cbica/projects/bbl_22q/data/derivatives_2025/PNC_freesurfer-post_QC/PNC_freesurfer_qc_euler_summary.csv</code></td>
<td id="Eknh">CUBIC</td>
<td id="}JDa" style="width: 372.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">sub-*_ses-PNC1_desc-FreeSurfer_qc.tsv +<br />
sub-</mark><em><mark class="highlight-default_background" data-notion-highlight="default_background">_</mark></em><mark class="highlight-default_background" data-notion-highlight="default_background">ses</mark><em><mark class="highlight-default_background" data-notion-highlight="default_background">-</mark></em><mark class="highlight-default_background" data-notion-highlight="default_background">_desc-FreeSurfer_qc.tsv</mark></td>
<td id="Elss" style="width: 432.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_freesurfer_qc_euler_summary.csv +<br />
22q_freesurfer_qc_euler_summary.csv</mark></td>
</tr>
<tr id="2fd44906-035d-80b6-85fb-ca1e8e290a1f" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">6</th>
<td id="worK" style="width: 179.12655639648438px"><code>slice_raw_T1.sh</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Get T1 QC images from fmriprep-anat</td>
<td id="Eknh">CUBIC</td>
<td id="}JDa" style="width: 372.9750061035156px">antsApplyTransforms via qsiprep</td>
<td id="Elss" style="width: 432.9750061035156px">{sub}_{ses}_S1.png<br />
{sub}_{ses}_S3.png<br />
{sub}_{ses}_A2png<br />
{sub}_{ses}_A3.png</td>
</tr>
<tr id="2fd44906-035d-807e-beef-c0044665b783" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">7</th>
<td id="worK" style="width: 179.12655639648438px"><code>generate_T1_rating_html.py</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Format pngs produced by <code>slice_raw_T1.sh</code> into html UI for rating, ratings can be exported into csv:<br />
<code>python /cbica/projects/bbl_22q/data/scripts/T1_QC_scripts/generate_T1_rating_html.py \ --root /cbica/projects/bbl_22q/data/T1_QC/slices \ --out /cbica/projects/bbl_22q/data/T1_QC/22q_T1_QC_ratings.html \ --portable \ --allow-missing</code></td>
<td id="Eknh">CUBIC</td>
<td id="}JDa" style="width: 372.9750061035156px">{sub}_{ses}_S1.png<br />
{sub}_{ses}_S3.png<br />
{sub}_{ses}_A2png<br />
{sub}_{ses}_A3.png</td>
<td id="Elss" style="width: 432.9750061035156px">22q_T1_QC_ratings.html</td>
</tr>
<tr id="2fd44906-035d-80cd-a864-fff042fa78af" dir="ltr">
<th id="@Vl|" class="simple-table-header-color simple-table-header" style="width: 49.98611068725586px">8</th>
<td id="worK" style="width: 179.12655639648438px"><code>22q_T1_QC_ratings_calc.Rmd</code></td>
<td id="yKpc" style="width: 246.30401611328125px">Get average across 4 images, taking tiebreaker score if there was a tie</td>
<td id="Eknh">Local</td>
<td id="}JDa" style="width: 372.9750061035156px">22q_T1_QC_ratings.html</td>
<td id="Elss" style="width: 432.9750061035156px"><mark class="highlight-default" data-notion-highlight="default">T1_QC_22q_with_avg</mark><mark class="highlight-default_background" data-notion-highlight="default_background">.csv</mark></td>
</tr>
<tr id="42c44906-035d-8077-a42b-c21db2fb882b" dir="ltr">
<th id="@Vl|" class="block-color-gray_background simple-table-header" style="width: 49.98611068725586px">9a</th>
<td id="worK" class="block-color-gray_background" style="width: 179.12655639648438px"><code>pNet_QC_PNC.Rmd</code></td>
<td id="yKpc" class="block-color-gray_background" style="width: 246.30401611328125px">Get pNet QC (delta spatial correponsdence, functional coherence) for PNC</td>
<td id="Eknh" class="block-color-gray_background">Local</td>
<td id="}JDa" class="block-color-gray_background" style="width: 372.9750061035156px">PNC_QC_Results_Extracted.csv</td>
<td id="Elss" class="block-color-gray_background" style="width: 432.9750061035156px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">Delta_Spatial_Correspondence_PNC_filtered.pdf</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
Functional_Coherence_PNC_filtered.pdf<br />
</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-blue_background" data-notion-highlight="blue_background"><strong>SFIg 10a</strong></mark></mark></td>
</tr>
<tr id="42c44906-035d-80c9-82e3-c2d44a85233f" dir="ltr">
<th id="@Vl|" class="block-color-gray_background simple-table-header" style="width: 49.98611068725586px">9b</th>
<td id="worK" class="block-color-gray_background" style="width: 179.12655639648438px"><code>pNet_QC_22q.Rmd</code></td>
<td id="yKpc" class="block-color-gray_background" style="width: 246.30401611328125px">Get pNet QC (delta spatial correponsdence, functional coherence) for 22q</td>
<td id="Eknh" class="block-color-gray_background">Local</td>
<td id="}JDa" class="block-color-gray_background" style="width: 372.9750061035156px">22q_QC_Results_Extracted.csv</td>
<td id="Elss" class="block-color-gray_background" style="width: 432.9750061035156px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">Delta_Spatial_Correspondence_22q_filtered.pdf</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
Functional_Coherence_22q_filtered.pdf<br />
</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-blue_background" data-notion-highlight="blue_background"><strong>SFIg 10b</strong></mark></mark></td>
</tr>
</tbody>
</table>

## Step 3a. Get metrics- Norming of atlas loadings to sum to 1

<table id="3b444906-035d-80cc-a1fb-e2161f3bf3ed" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-8034-99c6-c7b2583e1fda" dir="ltr">
<th id="O=V}" class="simple-table-header-color simple-table-header" style="width: 51px">Step</th>
<th id="^e:r" class="simple-table-header-color simple-table-header" style="width: 179.0500030517578px">Script Name</th>
<th id="cc_G" class="simple-table-header-color simple-table-header" style="width: 235.3874969482422px">Description</th>
<th id="rkid" class="simple-table-header-color simple-table-header">Run location</th>
<th id="X@s&gt;" class="simple-table-header-color simple-table-header" style="width: 376px">Dependencies</th>
<th id="M_OP" class="simple-table-header-color simple-table-header" style="width: 437px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-80e6-b7c4-c22620df1b8d" dir="ltr">
<th id="O=V}" class="simple-table-header-color simple-table-header" style="width: 51px">1</th>
<td id="^e:r" style="width: 179.0500030517578px"><code>Norm_atlas_sum_to_1.R</code></td>
<td id="cc_G" style="width: 235.3874969482422px">Norm group atlas so that loadings sum to 1 across networks</td>
<td id="rkid">Local</td>
<td id="X@s&gt;" style="width: 376px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_group_atlas.mat +<br />
hardparcel_group.dscalar.nii</mark></td>
<td id="M_OP" style="width: 437px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_group_atlas_normed.csv +<br />
PFN{net}_soft_parcel_normed.dscalar.nii</mark></td>
</tr>
</tbody>
</table>

## Step 3b. Get metrics- PNC functional and anatomical areas

<table id="2a444906-035d-80f8-9d57-c630aba2f8db" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="2a444906-035d-80b2-bd18-f21fa396d520" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">Step</th>
<th id="?cW`" class="simple-table-header-color simple-table-header" style="width: 178.7314910888672px">Script Name</th>
<th id="=?H~" class="simple-table-header-color simple-table-header" style="width: 246.1527862548828px">Description</th>
<th id="^aE&gt;" class="simple-table-header-color simple-table-header">Run location</th>
<th id="zHoI" class="simple-table-header-color simple-table-header" style="width: 379.9750061035156px">Dependencies</th>
<th id="N`T\" class="simple-table-header-color simple-table-header" style="width: 430.97503662109375px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3db44906-035d-80f1-9538-eed067f9ce78" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">1a</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>Norm_PFNs_sum_to_1_and_write_ciftis.R</code></td>
<td id="=?H~" style="width: 246.1527862548828px">Norm PFNs so that loadings sum to 1 across networks</td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">XXX_subject_list.txt +<br />
FN.mat per subject +<br />
hardparcel_group.dscalar.nii</mark><mark class="highlight-yellow_background" data-notion-highlight="yellow_background"><br />
</mark>+ <code>module load neuroR/0.2.0</code></td>
<td id="N`T\" style="width: 430.97503662109375px"><mark class="highlight-default_background" data-notion-highlight="default_background">{sub}_PFN_loadings_normed.csv +<br />
PFN{net}_soft_parcel_normed.dscalar.nii (per subject)</mark></td>
</tr>
<tr id="2a444906-035d-804d-97ff-c7ddbe904c11" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">1b</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>norm_PFNs_wrapper_PNC.sbatch</code></td>
<td id="=?H~" style="width: 246.1527862548828px">PNC wrapper for <code>Norm_PFNs_sum_to_1_and_write_ciftis.R</code></td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px"><code>Norm_PFNs_sum_to_1_and_write_ciftis.R</code></td>
<td id="N`T\" style="width: 430.97503662109375px"></td>
</tr>
<tr id="3b444906-035d-80cf-8658-db9eb9c7d3ba" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">2</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>area_calc_functions_PNC.py</code></td>
<td id="=?H~" style="width: 246.1527862548828px">Functions to get total cortical SA + network weighted SA (group and PFNs) for PNC</td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px">S1200.L.atlasroi.32k_fs_LR.shape.gii +<br />
S1200.R.atlasroi.32k_fs_LR.shape.gii</td>
<td id="N`T\" style="width: 430.97503662109375px"></td>
</tr>
<tr id="2fd44906-035d-80b4-9679-dcc9849966c2" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">3a</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>PNC_run_area_calcs_group.py</code></td>
<td id="=?H~" style="width: 246.1527862548828px">Run calculation to get total cortical SA + group atlas weighted SA for PNC</td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px"><code>area_calc_functions_PNC.py</code><mark class="highlight-default_background" data-notion-highlight="default_background"> + PFN{net}_soft_parcel_normed.dscalar.nii (group atlas) +<br />
sub-XXXX_ses-PNC1_acq-refaced_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii</mark></td>
<td id="N`T\" style="width: 430.97503662109375px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_summary_group.csv- tot</mark>al and group atlas network SAs per subject</td>
</tr>
<tr id="2fd44906-035d-80df-a28d-fbc8b12c6d52" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">3b</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>PNC_run_area_group.sbatch</code></td>
<td id="=?H~" style="width: 246.1527862548828px">Batch script to run <code>PNC_run_area_calcs_group.py</code> on slurm</td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px"><code>PNC_run_area_calcs_group.py</code><br />
<code>area_calc_functions_PNC.py</code></td>
<td id="N`T\" style="width: 430.97503662109375px"></td>
</tr>
<tr id="2fd44906-035d-8065-a626-c21341f1270e" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">4a</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>PNC_run_area_calcs_PFNs.py</code></td>
<td id="=?H~" style="width: 246.1527862548828px">Run calculation to get total cortical SA + PFN weighted SA for PNC</td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px"><code>area_calc_functions_PNC.py</code><mark class="highlight-default_background" data-notion-highlight="default_background">+<br />
PFN{net}_soft_parcel_normed.dscalar.nii (per subject) +<br />
sub-XXXX_ses-PNC1_acq-refaced_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii</mark></td>
<td id="N`T\" style="width: 430.97503662109375px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_summary_PFNs.csv</mark>- total and PFN SAs per subject</td>
</tr>
<tr id="2fd44906-035d-8006-ab44-e5e907a846df" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 49.98749923706055px">4b</th>
<td id="?cW`" style="width: 178.7314910888672px"><code>PNC_run_area_PFNs.sbatch</code></td>
<td id="=?H~" style="width: 246.1527862548828px">Batch script to run <code>PNC_run_area_calcs_PFNs.py</code> on slurm</td>
<td id="^aE&gt;">CUBIC</td>
<td id="zHoI" style="width: 379.9750061035156px"><code>PNC_run_area_calcs_PFNs.py</code><br />
<code>area_calc_functions_PNC.py</code></td>
<td id="N`T\" style="width: 430.97503662109375px"></td>
</tr>
<tr id="3df44906-035d-8086-a20e-cd0c64fd57a4" dir="ltr">
<th id="aX|q" class="block-color-default_background simple-table-header" style="width: 49.98749923706055px">5a</th>
<td id="?cW`" class="block-color-default_background" style="width: 178.7314910888672px"><code>template_surf_area_calc_functions_PNC.py</code></td>
<td id="=?H~" class="block-color-default_background" style="width: 246.1527862548828px">Functions to get PFN weighted SAs using template for PNC (functional extent)</td>
<td id="^aE&gt;" class="block-color-default_background">CUBIC</td>
<td id="zHoI" class="block-color-default_background" style="width: 379.9750061035156px">template fslr midthickness.surf.gii L and R + <mark class="highlight-default_background" data-notion-highlight="default_background">PFN{net}_soft_parcel_normed.dscalar.nii (per subject)</mark></td>
<td id="N`T\" class="block-color-default_background" style="width: 430.97503662109375px"></td>
</tr>
<tr id="3df44906-035d-80fe-aac4-f238f8f0c8d3" dir="ltr">
<th id="aX|q" class="block-color-default_background simple-table-header" style="width: 49.98749923706055px">5b</th>
<td id="?cW`" class="block-color-default_background" style="width: 178.7314910888672px"><code>PNC_run_template_area_calcs_PFNs.py</code></td>
<td id="=?H~" class="block-color-default_background" style="width: 246.1527862548828px">Run calculation to get PFN template SA</td>
<td id="^aE&gt;" class="block-color-default_background">CUBIC</td>
<td id="zHoI" class="block-color-default_background" style="width: 379.9750061035156px"><code>template_surf_area_calc_functions_PNC.py</code></td>
<td id="N`T\" class="block-color-default_background" style="width: 430.97503662109375px">PNC_template_summary_PFNs.csv</td>
</tr>
<tr id="3df44906-035d-80d9-ac17-c573d70363ef" dir="ltr">
<th id="aX|q" class="block-color-default_background simple-table-header" style="width: 49.98749923706055px">5c</th>
<td id="?cW`" class="block-color-default_background" style="width: 178.7314910888672px"><code>PNC_run_template_area_PFNs.sbatch</code></td>
<td id="=?H~" class="block-color-default_background" style="width: 246.1527862548828px">Batch script to run <code>PNC_run_template_area_calcs_PFNs.py</code></td>
<td id="^aE&gt;" class="block-color-default_background">CUBIC</td>
<td id="zHoI" class="block-color-default_background" style="width: 379.9750061035156px"><code>template_surf_area_calc_functions_PNC.py</code><br />
<code>PNC_run_template_area_PFNs.sbatch</code></td>
<td id="N`T\" class="block-color-default_background" style="width: 430.97503662109375px"></td>
</tr>
<tr id="3e244906-035d-80e6-8235-f80760afc769" dir="ltr">
<th id="aX|q" class="block-color-gray_background simple-table-header" style="width: 49.98749923706055px">6a</th>
<td id="?cW`" class="block-color-gray_background" style="width: 178.7314910888672px"><code>smooth_vert_areas_cifti_PNC.py</code></td>
<td id="=?H~" class="block-color-gray_background" style="width: 246.1527862548828px">Functions to smooth midthickness vertex-wise surface areas per subject</td>
<td id="^aE&gt;" class="block-color-gray_background">CUBIC</td>
<td id="zHoI" class="block-color-gray_background" style="width: 379.9750061035156px">S1200.L.atlasroi.32k_fs_LR.shape.gii +<br />
S1200.R.atlasroi.32k_fs_LR.shape.gii</td>
<td id="N`T\" class="block-color-gray_background" style="width: 430.97503662109375px"></td>
</tr>
<tr id="3e244906-035d-80bb-b431-da35fd21f278" dir="ltr">
<th id="aX|q" class="block-color-gray_background simple-table-header" style="width: 49.98749923706055px">6b</th>
<td id="?cW`" class="block-color-gray_background" style="width: 178.7314910888672px"><code>run_smooth_vert_areas_PNC.py</code></td>
<td id="=?H~" class="block-color-gray_background" style="width: 246.1527862548828px">Run smoothing per subject midthickness</td>
<td id="^aE&gt;" class="block-color-gray_background">CUBIC</td>
<td id="zHoI" class="block-color-gray_background" style="width: 379.9750061035156px"><code>smooth_vert_areas_cifti_PNC.py</code> +<br />
<mark class="highlight-default_background" data-notion-highlight="default_background">sub-XXXX_ses-PNC1_acq-refaced_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii +<br />
sub-XXXX_ses-PNC1_space-fsLR_den-32k_hemi-L/R_vertex_area_metric.func.gii</mark></td>
<td id="N`T\" class="block-color-gray_background" style="width: 430.97503662109375px">sub-XXXX_ses-PNC1_space-fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii</td>
</tr>
<tr id="3e244906-035d-80bd-9f9c-fe6d0dd9a0d8" dir="ltr">
<th id="aX|q" class="block-color-gray_background simple-table-header" style="width: 49.98749923706055px">6c</th>
<td id="?cW`" class="block-color-gray_background" style="width: 178.7314910888672px"><code>run_smoothing_PNC.sbatch</code></td>
<td id="=?H~" class="block-color-gray_background" style="width: 246.1527862548828px">Sbatch wrapper for <code>run_smooth_vert_areas_PNC.py</code></td>
<td id="^aE&gt;" class="block-color-gray_background">CUBIC</td>
<td id="zHoI" class="block-color-gray_background" style="width: 379.9750061035156px"><code>smooth_vert_areas_cifti_PNC.py</code> +<br />
<code>run_smooth_vert_areas_PNC.py</code></td>
<td id="N`T\" class="block-color-gray_background" style="width: 430.97503662109375px"></td>
</tr>
</tbody>
</table>

## Step 3c. Get metrics- 22q functional and anatomical areas

<table id="3b444906-035d-80ce-bcc7-df7cc36b7d2c" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-8009-b6d1-e550bdb88d37" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">Step</th>
<th id="FFvs" class="simple-table-header-color simple-table-header" style="width: 180.5500030517578px">Script Name</th>
<th id="arMe" class="simple-table-header-color simple-table-header" style="width: 248.5500030517578px">Description</th>
<th id="h?wB" class="simple-table-header-color simple-table-header">Run location</th>
<th id="[:Tq" class="simple-table-header-color simple-table-header" style="width: 383px">Dependencies</th>
<th id="fnxD" class="simple-table-header-color simple-table-header" style="width: 427px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3db44906-035d-8006-b870-d1b0664a6879" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">1a</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>Norm_PFNs_sum_to_1_and_write_ciftis.R</code></td>
<td id="arMe" style="width: 248.5500030517578px">Norm PFNs so that loadings sum to 1 across networks</td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px"><mark class="highlight-default_background" data-notion-highlight="default_background">XXX_subject_list.txt +<br />
FN.mat per subject +<br />
hardparcel_group.dscalar.nii</mark><mark class="highlight-yellow_background" data-notion-highlight="yellow_background"><br />
</mark>+ <code>module load neuroR/0.2.0</code></td>
<td id="fnxD" style="width: 427px"><mark class="highlight-default_background" data-notion-highlight="default_background">{sub}_PFN_loadings_normed.csv +<br />
PFN{net}_soft_parcel_normed.dscalar.nii (per subject)</mark></td>
</tr>
<tr id="3b444906-035d-80df-9d0b-de626cda4de1" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">1b</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>norm_PFNs_wrapper_22q.sbatch</code></td>
<td id="arMe" style="width: 248.5500030517578px">22q wrapper for <code>Norm_PFNs_sum_to_1_and_write_ciftis.R</code></td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px"><code>Norm_PFNs_sum_to_1_and_write_ciftis.R</code></td>
<td id="fnxD" style="width: 427px"></td>
</tr>
<tr id="3b444906-035d-80af-b006-ee33caf55ab7" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">2</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>area_calc_functions_22q.py</code></td>
<td id="arMe" style="width: 248.5500030517578px">Functions to get total cortical SA + network weighted SA (group and PFNs) for 22q</td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px">S1200.L.atlasroi.32k_fs_LR.shape.gii +<br />
S1200.R.atlasroi.32k_fs_LR.shape.gii</td>
<td id="fnxD" style="width: 427px"></td>
</tr>
<tr id="3b444906-035d-8032-8edb-d6d0523a1f44" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">3a</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>22q_run_area_calcs_group.py</code></td>
<td id="arMe" style="width: 248.5500030517578px">Run calculation to get total cortical SA + group atlas weighted SA for 22q</td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px"><code>area_calc_functions_22q.py</code><mark class="highlight-default_background" data-notion-highlight="default_background">+ PFN{net}_soft_parcel_normed.dscalar.nii (group atlas) +<br />
sub-XXX/ses-YYY/anat/sub-XXX_ses-YYY_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii</mark></td>
<td id="fnxD" style="width: 427px"><mark class="highlight-default_background" data-notion-highlight="default_background">22q_summary_group.csv- total and group atlas network SAs per subject</mark></td>
</tr>
<tr id="3b444906-035d-800d-9a27-c57d69b8ed87" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">3b</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>22q_run_area_group.sbatch</code></td>
<td id="arMe" style="width: 248.5500030517578px">Batch script to run <code>22q_run_area_calcs_group.py</code></td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px"><code>22q_run_area_calcs_group.py</code><br />
<code>area_calc_functions_22q.py</code></td>
<td id="fnxD" style="width: 427px"></td>
</tr>
<tr id="3b444906-035d-8069-9369-ec3d9a6741a5" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">4a</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>22q_run_area_calcs_PFNs.py</code></td>
<td id="arMe" style="width: 248.5500030517578px">Run calculation to get total cortical SA + PFN weighted SA</td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px"><code>area_calc_functions_22q.py</code><mark class="highlight-default_background" data-notion-highlight="default_background">+<br />
PFN{net}_soft_parcel_normed.dscalar.nii (per subject) +<br />
sub-XXX/ses-YYY/anat/sub-XXX_ses-YYY_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii</mark></td>
<td id="fnxD" style="width: 427px"><mark class="highlight-default_background" data-notion-highlight="default_background">22q_summary_PFNs.csv</mark>- total and PFN SAs per subject</td>
</tr>
<tr id="3b444906-035d-802f-89fe-e7ae73396323" dir="ltr">
<th id="FUOX" class="simple-table-header-color simple-table-header" style="width: 49px">4b</th>
<td id="FFvs" style="width: 180.5500030517578px"><code>22q_run_area_PFNs.sbatch</code></td>
<td id="arMe" style="width: 248.5500030517578px">Batch script to run <code>22q_run_area_calcs_PFNs.py</code> on slurm</td>
<td id="h?wB">CUBIC</td>
<td id="[:Tq" style="width: 383px"><code>22q_run_area_calcs_PFNs.py</code><br />
<code>area_calc_functions_22q.py</code></td>
<td id="fnxD" style="width: 427px"></td>
</tr>
<tr id="3df44906-035d-8018-881f-ee3cf0cdfc0f" dir="ltr">
<th id="FUOX" class="block-color-default_background simple-table-header" style="width: 49px">5a</th>
<td id="FFvs" class="block-color-default_background" style="width: 180.5500030517578px"><code>template_surf_area_calc_functions_22q.py</code></td>
<td id="arMe" class="block-color-default_background" style="width: 248.5500030517578px">Functions to get PFN weighted SAs using template for 22q (functional extent)</td>
<td id="h?wB" class="block-color-default_background">CUBIC</td>
<td id="[:Tq" class="block-color-default_background" style="width: 383px">template fslr midthickness.surf.gii L and R + <mark class="highlight-default_background" data-notion-highlight="default_background">PFN{net}_soft_parcel_normed.dscalar.nii (per subject)</mark></td>
<td id="fnxD" class="block-color-default_background" style="width: 427px"></td>
</tr>
<tr id="3df44906-035d-80c0-abf1-e5d0687761a6" dir="ltr">
<th id="FUOX" class="block-color-default_background simple-table-header" style="width: 49px">5b</th>
<td id="FFvs" class="block-color-default_background" style="width: 180.5500030517578px"><code>22q_run_template_area_calcs_PFNs.py</code></td>
<td id="arMe" class="block-color-default_background" style="width: 248.5500030517578px">Run calculation to get PFN template SA</td>
<td id="h?wB" class="block-color-default_background">CUBIC</td>
<td id="[:Tq" class="block-color-default_background" style="width: 383px"><code>template_surf_area_calc_functions_22q.py</code></td>
<td id="fnxD" class="block-color-default_background" style="width: 427px">22q_template_summary_PFNs.csv</td>
</tr>
<tr id="3df44906-035d-8085-b616-d8bac5f64cb0" dir="ltr">
<th id="FUOX" class="block-color-default_background simple-table-header" style="width: 49px">5c</th>
<td id="FFvs" class="block-color-default_background" style="width: 180.5500030517578px"><code>22q_run_template_area_PFNs.sbatch</code></td>
<td id="arMe" class="block-color-default_background" style="width: 248.5500030517578px">Batch script to run <code>22q_run_template_area_calcs_PFNs.py</code></td>
<td id="h?wB" class="block-color-default_background">CUBIC</td>
<td id="[:Tq" class="block-color-default_background" style="width: 383px"><code>template_surf_area_calc_functions_22q.py</code><br />
<code>22q_run_template_area_calcs_PFNs.py</code></td>
<td id="fnxD" class="block-color-default_background" style="width: 427px"></td>
</tr>
<tr id="3e244906-035d-8073-982f-f186cf9acd90" dir="ltr">
<th id="FUOX" class="block-color-gray_background simple-table-header" style="width: 49px">6a</th>
<td id="FFvs" class="block-color-gray_background" style="width: 180.5500030517578px"><code>smooth_vert_areas_cifti_22q.py</code></td>
<td id="arMe" class="block-color-gray_background" style="width: 248.5500030517578px">Functions to smooth midthickness vertex-wise surface areas per subject</td>
<td id="h?wB" class="block-color-gray_background">CUBIC</td>
<td id="[:Tq" class="block-color-gray_background" style="width: 383px">S1200.L.atlasroi.32k_fs_LR.shape.gii +<br />
S1200.R.atlasroi.32k_fs_LR.shape.gii</td>
<td id="fnxD" class="block-color-gray_background" style="width: 427px"></td>
</tr>
<tr id="3e244906-035d-806a-a31e-e3fa98b19890" dir="ltr">
<th id="FUOX" class="block-color-gray_background simple-table-header" style="width: 49px">6b</th>
<td id="FFvs" class="block-color-gray_background" style="width: 180.5500030517578px"><code>run_smooth_vert_areas_22q.py</code></td>
<td id="arMe" class="block-color-gray_background" style="width: 248.5500030517578px">Run smoothing per subject midthickness</td>
<td id="h?wB" class="block-color-gray_background">CUBIC</td>
<td id="[:Tq" class="block-color-gray_background" style="width: 383px"><code>smooth_vert_areas_cifti_22q.py</code> +<br />
sub-XXX_ses-YYY_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii <mark class="highlight-default_background" data-notion-highlight="default_background">+<br />
sub-XXX_ses-YYY_space-fsLR_den-32k_hemi-L/R_vertex_area_metric.func.gii</mark></td>
<td id="fnxD" class="block-color-gray_background" style="width: 427px">sub-XXX_ses-YYY_space-fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii</td>
</tr>
<tr id="3e244906-035d-80d6-9e10-ff3fa7421002" dir="ltr">
<th id="FUOX" class="block-color-gray_background simple-table-header" style="width: 49px">6c</th>
<td id="FFvs" class="block-color-gray_background" style="width: 180.5500030517578px"><code>run_smoothing_22q.sbatch</code></td>
<td id="arMe" class="block-color-gray_background" style="width: 248.5500030517578px">Sbatch wrapper for <code>run_smooth_vert_areas_22q.py</code></td>
<td id="h?wB" class="block-color-gray_background">CUBIC</td>
<td id="[:Tq" class="block-color-gray_background" style="width: 383px"><code>smooth_vert_areas_cifti_22q.py</code> +<br />
<code>run_smooth_vert_areas_22q.py</code></td>
<td id="fnxD" class="block-color-gray_background" style="width: 427px"></td>
</tr>
</tbody>
</table>

## Step 4. Get final samples

<table id="3b444906-035d-8025-9744-fd031d8930df" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-80ca-8331-f9493674a466" dir="ltr">
<th id="O\Uf" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="cKUo" class="simple-table-header-color simple-table-header" style="width: 169px">Script Name</th>
<th id="&lt;Rdk" class="simple-table-header-color simple-table-header" style="width: 256px">Description</th>
<th id="fNB:" class="simple-table-header-color simple-table-header">Run location</th>
<th id="mm;_" class="simple-table-header-color simple-table-header" style="width: 380px">Dependencies</th>
<th id="sRiA" class="simple-table-header-color simple-table-header" style="width: 432.0249938964844px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-808b-ae3a-ec91c334b4f9" dir="ltr">
<th id="O\Uf" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="cKUo" style="width: 169px"><code>get_PNC_sample.Rmd</code></td>
<td id="&lt;Rdk" style="width: 256px">Get final sample list for PNC subjects based on QC criteria</td>
<td id="fNB:">Local</td>
<td id="mm;_" style="width: 380px">demo_PNC.csv + PNC_freesurfer_qc_euler_summary.csv +<br />
study-PNC_desc-T1_qc.tsv</td>
<td id="sRiA" style="width: 432.0249938964844px"><mark class="highlight-default_background" data-notion-highlight="default_background">filtered_demo_PNC.csv</mark></td>
</tr>
<tr id="3b444906-035d-808f-a8b1-cf59e9bed2fc" dir="ltr">
<th id="O\Uf" class="simple-table-header-color simple-table-header" style="width: 50px">2</th>
<td id="cKUo" style="width: 169px"><code>get_22q_sample.Rmd</code></td>
<td id="&lt;Rdk" style="width: 256px">Get final sample list for 22q subjects based on QC criteria</td>
<td id="fNB:">Local</td>
<td id="mm;_" style="width: 380px"><mark class="highlight-default_background" data-notion-highlight="default_background">demo_22q.csv + 22q_freesurfer_qc_euler_summary.csv +<br />
T1_QC_22q_with_avg.csv</mark></td>
<td id="sRiA" style="width: 432.0249938964844px"><mark class="highlight-default_background" data-notion-highlight="default_background">filtered_demo_22q.csv</mark></td>
</tr>
<tr id="3b444906-035d-80d3-9c47-ea1a79958d2f" dir="ltr">
<th id="O\Uf" class="simple-table-header-color simple-table-header" style="width: 50px">3</th>
<td id="cKUo" style="width: 169px"><code>22q_PNC_demo_matching_cleaned.Rmd</code></td>
<td id="&lt;Rdk" style="width: 256px">Get demographically matched sample by three rounds of matching</td>
<td id="fNB:">Local</td>
<td id="mm;_" style="width: 380px"><mark class="highlight-default_background" data-notion-highlight="default_background">filtered_demo_PNC.csv +<br />
filtered_demo_22q.csv +<br />
</mark></td>
<td id="sRiA" style="width: 432.0249938964844px"><mark class="highlight-default_background" data-notion-highlight="default_background">matched_all_demo_QC_median_fd_r1x3.csv + </mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">stats_matched_all_demo_QC_median_fd_r1x3</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>STable 5</strong></mark></mark></td>
</tr>
</tbody>
</table>

## Step 5. Network-level models of normative scaling (Fig 2)

<table id="3b444906-035d-8095-85e8-d6ede95955db" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-80e3-9e63-d01a5813ddfa" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="]Kwi" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 384px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 428px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-8093-aee9-eb50fcd9fde2" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Test_diff_PFNs_vs_group.Rmd</code></td>
<td id=";N~c" style="width: 262.9375px">Test difference between PFN + group atlas scaling effects</td>
<td id="]Kwi">Local<br />
(~3 hours each)</td>
<td id="XzKr" style="width: 384px">PNC_summary_PFNs.csv +<br />
PNC_summary_group.csv</td>
<td id="Q[@V" style="width: 428px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_Group_vs_PFN_boot_results_two_sided.csv</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>STable 1</strong></mark></td>
</tr>
<tr id="3b444906-035d-8035-95c9-c1eeab4ee8a6" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">2</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Models_PNC_group_cleaned.Rmd</code></td>
<td id=";N~c" style="width: 262.9375px">Get allometry betas between log(group atlas area) and log(TCA)<br />
<mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 2a</strong></mark><mark class="highlight-orange" data-notion-highlight="orange"> <strong></strong> </mark><mark class="highlight-default" data-notion-highlight="default">(+ sensitivity analyses)</mark></td>
<td id="]Kwi">Local</td>
<td id="XzKr" style="width: 384px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_summary_group.csv +<br />
filtered_demo_PNC.csv</mark></td>
<td id="Q[@V" style="width: 428px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_group_log_log_summary_results_bonf_REML_netnames.csv +</mark><br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_group_log_log_scaling_plot_starred_REML_netnames_gray.png</mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 2a</strong></mark></td>
</tr>
<tr id="3b444906-035d-807f-ab58-ed51b7f87ee9" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">3</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Models_PNC_PFNs_cleaned.Rmd</code></td>
<td id=";N~c" style="width: 262.9375px">Get allometry betas between log(PFN area) and log(TCA)<br />
<mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 2b</strong></mark><mark class="highlight-orange" data-notion-highlight="orange"> <strong></strong> </mark><mark class="highlight-default" data-notion-highlight="default">(+ sensitivity analyses)</mark></td>
<td id="]Kwi">Local</td>
<td id="XzKr" style="width: 384px">PNC_summary_PFNs.csv +<br />
22q_summary_PFNs.csv +<br />
22q_Group_vs_PFN_cont_matched_boot_results_two_sided.csv +<br />
22q_Group_vs_PFN_uncont_matched_boot_results_two_sided.csv +<br />
matched_all_demo_QC_median_fd_r1x3.csv</td>
<td id="Q[@V" style="width: 428px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_filtered_all.csv +<br />
</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv </mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background">S</mark></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Table 1</strong></mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_PFNs_log_log_scaling_plot_starred_REML_netnames_gray.png</mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 2b</strong></mark></td>
</tr>
<tr id="3b444906-035d-80cc-b53b-f6f2e6ae5f18" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">4</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Cross_method_scaling_scatterplots.Rmd</code></td>
<td id=";N~c" style="width: 262.9375px">Get visualization of comparison between allometric effects of PFNs and group atlas <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 2c</strong></mark></td>
<td id="]Kwi">Local</td>
<td id="XzKr" style="width: 384px">PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv<br />
PNC_group_log_log_summary_results_bonf_REML_netnames.csv<br />
log_log_temp_func_area_summary_results.csv +<br />
PNC_Group_atlas_PFN_sizes_and_avg_loading.csv +<br />
PNC_Group_vs_PFN_boot_results_two_sided.csv</td>
<td id="Q[@V" style="width: 428px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">All_networks_group_vs_PFN_scaling_effects_with_corr_points_3_8_outlines_equality_residual_lines.png</mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 2c</strong></mark></td>
</tr>
<tr id="3b444906-035d-80c7-83ac-f4f6a040d623" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">5</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Get_scaling_effect_maps.R</code></td>
<td id=";N~c" style="width: 262.9375px">Get effect size maps of allometric effects of both PFNs and group atlas <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 2d, e</strong></mark></td>
<td id="]Kwi">Local</td>
<td id="XzKr" style="width: 384px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_group_hard_parcellation.dscalar.nii +<br />
PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv +<br />
PNC_group_log_log_summary_results_bonf_REML_netnames.csv +<br />
</mark>PNC_Group_vs_PFN_boot_results_two_sided.csv +<br />
log_log_temp_func_area_summary_results.csv</td>
<td id="Q[@V" style="width: 428px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_PFN_scaling_effect_map_relative_0_unthres.dscalar.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_group_scaling_effect_map_relative_0_unthres.dscalar.nii<br />
</mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 2d, e</strong></mark></td>
</tr>
<tr id="3b444906-035d-80a0-b70a-fb41f9b4242f" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">6</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Plotting_log_log_scatterplots_cleaned.Rmd</code></td>
<td id=";N~c" style="width: 262.9375px">Get log-log plots of both group and atlas network allometry <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 2f</strong></mark></td>
<td id="]Kwi">Local</td>
<td id="XzKr" style="width: 384px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_summary_group.csv +<br />
PNC_summary_PFNs.csv +<br />
filtered_demo_PNC.csv</mark></td>
<td id="Q[@V" style="width: 428px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_Group_PFNXX_adj_log_log_scatterplot_isometric_diag_anchored.png</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
PNC_PFNs_PFNXX_adj_log_log_scatterplot_isometric_diag_anchored.png </mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 2f; SFig 2</strong></mark></td>
</tr>
<tr id="42c44906-035d-80e0-a17e-f6b0768afad4" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 51px">7</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Models_PNC_PFNs_func_template_size_cleaned.Rmd</code></td>
<td id=";N~c" style="width: 262.9375px">Functional extent models</td>
<td id="]Kwi">Local</td>
<td id="XzKr" style="width: 384px">PNC_template_summary_PFNs.csv +<br />
PNC_summary_PFNs.csv +<br />
filtered_demo_PNC.csv</td>
<td id="Q[@V" style="width: 428px">PNC_temp_func_log_log_scaling_plot_0.8-1.31_bonf_REML_netnames_gray.pdf +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">log_log_temp_func_area_summary_results.csv</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>STable 1</strong></mark></td>
</tr>
<tr id="42c44906-035d-8081-a54e-fb101538d179" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 51px">8</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Age_sensitivity_scatterplots_scaling.Rmd</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Plot age covariate sensitivity scatterplots</td>
<td id="]Kwi" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 384px">PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv +<br />
PNC_group_log_log_summary_results_bonf_REML_netnames.csv +<br />
PNC_PFNs_log_log_no_age_summary_results_bonf_REML_netnames.csv +<br />
PNC_group_log_log_no_age_summary_results_bonf_REML_netnames.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 428px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">PFN_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf </mark>+<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">Group_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf </mark>+<br />
Age_cov_model_corrs_PFN+Group.csv <mark class="highlight-blue" data-notion-highlight="blue"><strong>SFig 3</strong></mark></td>
</tr>
<tr id="42c44906-035d-804c-9801-ef3181710b45" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 51px">9</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Anderson_allometry_rank_comp.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Run comparison with Anderson allometry results</td>
<td id="]Kwi" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 384px">PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv +<br />
PNC_Group_atlas_PFN_sizes_and_avg_loading.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 428px">Anderson_Spearman_11.csv +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">Anderson_v_Sun_Yeo_11_size_3_8_outline.pdf </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>SFig 4</strong></mark></td>
</tr>
</tbody>
</table>

## Step 6. Network-level models of 22q11DS effect (Fig 4)

<table id="3b444906-035d-8063-9f92-f1947b0f9237" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-80b3-af76-ff64a80ac7c7" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 255.9375px">Description</th>
<th id="ZMkP" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 376px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 440px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-802b-ae2d-fd2611416b65" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Models_22q_group_cleaned.Rmd</code></td>
<td id=";N~c" style="width: 255.9375px">Get relationship between TCA and 22q <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 4a</strong></mark> as well as 22q effects on group atlas networks with and without scaling control <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 4b</strong></mark></td>
<td id="ZMkP">Local</td>
<td id="XzKr" style="width: 376px">PNC_summary_group.csv<br />
22q_summary_group.csv<br />
matched_all_demo_QC_median_fd_r1x3.csv</td>
<td id="Q[@V" style="width: 440px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_impact_on_TCA_adj_raw_binary_plot_ggavg_REML_flipped_subclass.pdf </mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>Fig 4a</strong></mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"><br />
</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_Group_no_TCA_age_summary_results_bonf_REML_netnames_subclass.csv</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>S</strong></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Table 2</strong></mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
22q_Group_no_TCA_plot_REML_bonf_EXP_REL_100perc_subclass.pdf</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>Fig 4b</strong></mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"><br />
</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_Group_TCA_euler_age_summary_results_bonf_REML_netnames_subclass.csv</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>S</strong></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Table 2</strong> </mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background">+</mark><br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_Group_TCA_euler_age_plot_REML_bonf_EXP_REL_100perc_subclass.pdf </mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>Fig 4b</strong></mark></mark></td>
</tr>
<tr id="3b444906-035d-8018-921a-eaad9a14cc77" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Models_22q_PFN_cleaned.Rmd</code></td>
<td id=";N~c" style="width: 255.9375px">Get 22q effects on PFNs with and without scaling control <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 4c</strong></mark></td>
<td id="ZMkP">Local</td>
<td id="XzKr" style="width: 376px">PNC_summary_PFNs.csv<br />
22q_summary_PFNs.csv<br />
matched_all_demo_QC_median_fd_r1x3.csv</td>
<td id="Q[@V" style="width: 440px"><mark class="highlight-default_background" data-notion-highlight="default_background">22q_PNC_matched_all.csv +<br />
</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_PFN_no_TCA_summary_results_bonf_REML_subclass.csv</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>S</strong></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Table 2</strong> </mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background">+</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
22q_PFN_no_TCA_plot_REML_bonf_EXP_REL_100perc_subclass.pdf </mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>Fig 4c</strong></mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"><br />
</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_PFN_TCA_euler_age_summary_results_bonf_REML_subclass.csv</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>S</strong></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Table 2</strong> </mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background">+</mark><br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_PFN_TCA_euler_age_plot_REML_bonf_EXP_REL_100perc_subclass.pdf</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>Fig 4c</strong></mark></mark></td>
</tr>
<tr id="3b444906-035d-80a5-b1cd-f97c574b4c01" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">3</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Get_22q_effect_maps.R</code></td>
<td id=";N~c" style="width: 255.9375px">Get effect size maps of 22q effects of both PFNs and group atlas <mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 4d,e</strong></mark></td>
<td id="ZMkP">Local</td>
<td id="XzKr" style="width: 376px">hardparcel_group.dscalar.nii + 2<mark class="highlight-default_background" data-notion-highlight="default_background">2q_Group_no_TCA_age_summary_results_bonf_REML_netnames_subclass.csv +<br />
22q_Group_TCA_euler_age_summary_results_bonf_REML_netnames_subclass.csv +<br />
22q_PFN_no_TCA_summary_results_bonf_REML_subclass.csv +<br />
22q_PFN_TCA_euler_age_summary_results_bonf_REML_subclass.csv</mark></td>
<td id="Q[@V" style="width: 440px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_group_TCA_uncont_unthres_subclass.dscalar.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_group_TCA_unthres_subclass.dscalar.nii</mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 4d</strong> </mark>+<br />
<mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_effect_on_PFNs_TCA_uncont_unthres_subclass</mark></mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">.dscalar.nii </mark>+<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_effect_on_PFNs_TCA_unthres_subclass.dscalar.nii </mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 4e</strong></mark></td>
</tr>
<tr id="42c44906-035d-8053-ac5a-e427de002018" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Test_diff_PFNs_v_group_22q_models.Rmd</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 255.9375px">Test difference between PFN + group atlas 22q effect (debatable if needed to re-run; result is null across all networks)</td>
<td id="ZMkP" class="block-color-gray_background">Local<br />
(~3 hours)</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">PNC_summary_PFNs.csv +<br />
22q_summary_PFNs.csv +<br />
PNC_summary_group.csv +<br />
22q_summary_group.csv +<br />
matched_all_demo_QC_median_fd_r1x3.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 440px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_Group_vs_PFN_raw_matched_boot_results_two_sided.csv<br />
Table</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>S</strong></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Table 2</strong></mark></mark></td>
</tr>
<tr id="3b444906-035d-8062-961b-d4dd5eff0997" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Models_22q_PFNs_func_template_size_cleaned.Rmd</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 255.9375px">Functional extent models (both with and without scaling control)</td>
<td id="ZMkP" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">PNC_template_summary_PFNs.csv +<br />
22q_template_summary_PFNs.csv +<br />
matched_all_demo_QC_median_fd_r1x3.csv +<br />
PNC_summary_group.csv<br />
22q_summary_group.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 440px">log_log_22q_temp_func_area_plot_subclass_bonf.png +<br />
log_log_22q_temp_func_area_summary_results_subclass.csv +<br />
log_log_22q_temp_func_area_no_TCA_plot_subclass_bonf.pdf +<br />
log_log_22q_temp_func_area_no_TCA_summary_results_subclass.csv</td>
</tr>
<tr id="3e044906-035d-80b0-a4fe-e9f23a5a9268" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Models_22q_PFN_interX.Rmd</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 255.9375px">Test interaction effects of 22q effects with scaling, sex, and age on PFN network areas</td>
<td id="ZMkP" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">PNC_summary_PFNs.csv +<br />
22q_summary_PFNs.csv +<br />
matched_all_demo_QC_median_fd_r1x3.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 440px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">PFN_22qxTCA_interaction_summary_results_bonf_REML_netnames_subclass.csv</mark> +<br />
22q_strat_PFNs_log_log_summary_results_bonf_REML_netnames.csv +<br />
PNC_strat_PFNs_log_log_summary_results_bonf_REML_netnames.csv +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_22q_PFN3_pooled_interaction_log_log_PFN_scaling.pdf </mark>+<br />
PFN_22qxSex_interaction_summary_results_REML_bonf_netnames_subclass.csv +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PFN_22qxAge_interaction_summary_results_REML_bonf_netnames_subclass.csv</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PFN9_age_nteraction_standardized_rawscale_REML_subclass.pdf</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PFN6_age_interaction_standardized_rawscale_REML_subclass.pdf</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>EFig 3, STable 3</strong></mark></td>
</tr>
<tr id="3e044906-035d-8003-a4cc-df129cc568f0" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">7</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Models_22q_group_interX.Rmd</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 255.9375px">Test interaction effects of 22q effects with scaling, sex, and age on group atlas network areas</td>
<td id="ZMkP" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">PNC_summary_group.csv +<br />
22q_summary_group.csv +<br />
matched_all_demo_QC_median_fd_r1x3.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 440px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">Group_22qxTCA_interaction_summary_results_bonf_REML_netnames_subclass.csv </mark>+<br />
22q_strat_Group_log_log_summary_results_bonf_REML_netnames.csv +<br />
PNC_strat_Group_log_log_summary_results_bonf_REML_netnames.csv +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PNC_22q_PFN3_pooled_interaction_log_log_Group_scaling.pdf </mark>+<br />
Group_22qxSex_interaction_summary_results_REML_bonf_netnames_subclass.csv +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">Group_22qxAge_interaction_summary_results_REML_bonf_netnames_subclass.csv</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>EFig 3, STable 3</strong></mark></td>
</tr>
<tr id="42c44906-035d-80fe-8960-e6b9fe5b1339" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">8</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Age_sensitivity_scatterplots_22q.Rmd</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 255.9375px">Plot age covariate sensitivity scatterplots</td>
<td id="ZMkP" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">22q_PFN_TCA_euler_age_summary_results_bonf_REML_subclass.csv +<br />
22q_Group_TCA_euler_age_summary_results_bonf_REML_netnames_subclass.csv +<br />
22q_PFN_TCA_no_age_summary_results_bonf_REML_subclass.csv +<br />
22q_Group_TCA_no_age_summary_results_bonf_REML_netnames_subclass.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 440px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_PFN_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_Group_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf</mark> +<br />
22q_age_cov_model_corrs_PFN+Group.csv <mark class="highlight-blue" data-notion-highlight="blue"><strong>SFig 7</strong></mark></td>
</tr>
</tbody>
</table>

## Step 3d. Get metrics- get features ready for vertex-level PFN models for PNC and 22q

<table id="3b444906-035d-80c0-8b24-f65eb9ddaee2" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-80f0-b28e-e14812d1ecb2" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 51.98749923706055px">Step</th>
<th id="?cW`" class="simple-table-header-color simple-table-header" style="width: 166.72500610351562px">Script Name</th>
<th id="=?H~" class="simple-table-header-color simple-table-header" style="width: 245.15000915527344px">Description</th>
<th id="azbD" class="simple-table-header-color simple-table-header">Run location</th>
<th id="zHoI" class="simple-table-header-color simple-table-header" style="width: 381.9750061035156px">Dependencies</th>
<th id="N`T\" class="simple-table-header-color simple-table-header" style="width: 449.97503662109375px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3db44906-035d-80b7-9a11-d6d168b0da17" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 51.98749923706055px">1</th>
<td id="?cW`" style="width: 166.72500610351562px"><code>build_feature_idx_mask.py</code></td>
<td id="=?H~" style="width: 245.15000915527344px">Get non-all-zero across all participants indices (exlcudes low-signal regions):<br />
<code>python build_feature_idx_mask.py \ --csv-path /cbica/projects/bbl_22q/analysis/allometry/inputs/filtered_demo_PNC.csv \ --fn-dir /cbica/projects/bbl_22q/analysis/pfn/data/PNC_PFNs/Personalized_FN \ --out-path /cbica/projects/bbl_22q/analysis/allometry/inputs/PNC_features_indices.npy</code></td>
<td id="azbD">CUBIC</td>
<td id="zHoI" style="width: 381.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">filtered_demo_PNC.csv<br />
+ /cbica/projects/bbl_22q/analysis/pfn/data/PNC_PFNs/Personalized_FN/sub*/FN.mat</mark></td>
<td id="N`T\" style="width: 449.97503662109375px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_features_indices.npy</mark></td>
</tr>
<tr id="3b444906-035d-8048-ae9a-e8edfb5a7976" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 51.98749923706055px">2</th>
<td id="?cW`" style="width: 166.72500610351562px"><code>extract_PFN_loadings_normed.py</code></td>
<td id="=?H~" style="width: 245.15000915527344px">Get variable normed PFN loadings</td>
<td id="azbD">CUBIC</td>
<td id="zHoI" style="width: 381.9750061035156px"><mark class="highlight-default_background" data-notion-highlight="default_background">{sub}_PFN_loadings_normed.csv + PNC_features_indices.npy </mark></td>
<td id="N`T\" style="width: 449.97503662109375px"></td>
</tr>
<tr id="3b444906-035d-8020-afa1-e1237dd47be5" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 51.98749923706055px">2a</th>
<td id="?cW`" style="width: 166.72500610351562px"><code>PNC_run_extract_PFN_loadings_normed.sbatch</code></td>
<td id="=?H~" style="width: 245.15000915527344px">PNC batch script for <code>extract_PFN_loadings_normed.py</code></td>
<td id="azbD">CUBIC</td>
<td id="zHoI" style="width: 381.9750061035156px"><code>extract_PFN_loadings_normed.py </code><mark class="highlight-default_background" data-notion-highlight="default_background"> + filtered_demo_PNC.csv</mark></td>
<td id="N`T\" style="width: 449.97503662109375px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_PFNs_nonzero_normed_npz/sub-XXXX/ses-PNC1/PFN/sub-XXXX_ses-PNC1_PFN_loadings_masked_235355.npz</mark></td>
</tr>
<tr id="3b444906-035d-80d8-b528-ee7e3068088f" dir="ltr">
<th id="aX|q" class="simple-table-header-color simple-table-header" style="width: 51.98749923706055px">2b</th>
<td id="?cW`" style="width: 166.72500610351562px"><code>22q_run_extract_PFN_loadings_normed.sbatch</code></td>
<td id="=?H~" style="width: 245.15000915527344px">22q batch script for <code>extract_PFN_loadings_normed.py</code></td>
<td id="azbD">CUBIC</td>
<td id="zHoI" style="width: 381.9750061035156px"><code>extract_PFN_loadings_normed.py </code><mark class="highlight-default_background" data-notion-highlight="default_background"> + filtered_demo_22q.csv + area directory to resolve sub/sess directory structure</mark></td>
<td id="N`T\" style="width: 449.97503662109375px"><mark class="highlight-default_background" data-notion-highlight="default_background">Final_PFNs_22q_nonzero_normed_npz/sub-XXXX/ses-YYYY/PFN/sub-XXXX_ses-YYYY_PFN_loadings_masked_235355.npz</mark></td>
</tr>
</tbody>
</table>

## Step 7a. Run vertex-level gams for normative scaling

<table id="3b444906-035d-8021-ae53-deccbbe6c88c" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-805b-87ec-f8a7116bf038" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="iNCZ" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 377px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 453px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-8057-bb8a-db905d86e6de" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>PNC_build_feature_mat_vert_loadings.py</code></td>
<td id=";N~c" style="width: 262.9375px">Compiles subject-level PFN feature list npz files into hdf5 for PNC to facilitate gam models:<br />
<code>python PNC_build_feature_mat_vert_loadings.py</code></td>
<td id="iNCZ">CUBIC</td>
<td id="XzKr" style="width: 377px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_PFNs_nonzero_normed_npz/sub-XXXX/ses-PNC1/PFN/sub-XXXX_ses-PNC1_PFN_loadings_masked_235355.npz +<br />
filtered_demo_PNC.csv</mark></td>
<td id="Q[@V" style="width: 453px">PNC_filtered_compiled_vert_normed_loadings.h5</td>
</tr>
<tr id="3b444906-035d-8039-bd2c-e2a46812bdc3" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2a</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_log_PFN_vert_loadings_gams_chunk.R</code></td>
<td id=";N~c" style="width: 262.9375px">Run PFN gam models via chunks, also gives model-fit predictions based on inputs of 100 evenly spaced values between 1st and 99th percentile TSA</td>
<td id="iNCZ">CUBIC<br />
(~4 hours)</td>
<td id="XzKr" style="width: 377px">PNC_filtered_compiled_vert_normed_loadings.h5 +<br />
PNC_filtered_all.csv +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" style="width: 453px">091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC/gam_chunk_%04d_feat_%d_%d.rds</td>
</tr>
<tr id="3b444906-035d-8071-ae28-e332061be608" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2b</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_log_run_PFN_vert_loadings_gams.sbatch</code></td>
<td id=";N~c" style="width: 262.9375px">Batch script for <code>TCA_log_PFN_vert_loadings_gams_chunk.R</code></td>
<td id="iNCZ">CUBIC</td>
<td id="XzKr" style="width: 377px"><code>TCA_log_PFN_vert_loadings_gams_chunk.R </code></td>
<td id="Q[@V" style="width: 453px"></td>
</tr>
<tr id="3b444906-035d-8029-bc90-f68a6b5b6121" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2c</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_log_compile_PFN_loadings_gam_chunks_into_hdf5.R</code></td>
<td id=";N~c" style="width: 262.9375px">Compiles rds gam result files into hdf5 file:<br />
<code>Rscript TCA_log_compile_PFN_loadings_gam_chunks_into_hdf5.R \</code><br />
<code>--indir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC/" \</code><br />
<code>--out-h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5" \</code><br />
<code>--total-len 235355 \</code><br />
<code>--compression-level 4 \</code><br />
<code>--chunk-rows 5000</code></td>
<td id="iNCZ">CUBIC</td>
<td id="XzKr" style="width: 377px"><code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" style="width: 453px">091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5</td>
</tr>
<tr id="3e244906-035d-80b4-9cc0-d75fd3bf2cb4" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">3</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>PNC_build_feature_mat_vert_SAs.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compiles subject-level vertex SA feature list npz files across matched sample into hdf5 to facilitate gam models</td>
<td id="iNCZ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 377px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_areas/sub-XXXX/ses-PNC1/*fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii +<br />
filtered_demo_PNC.csv</mark></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px">PNC_filtered_compiled_vertex_SAs_smoothed_10mm.h5</td>
</tr>
<tr id="3e244906-035d-8001-ba3f-ccf8c202e33c" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_vert_SAs_gams_chunk.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Run vertex SA gam models via chunks</td>
<td id="iNCZ" class="block-color-gray_background">CUBIC<br />
(~2 hours)</td>
<td id="XzKr" class="block-color-gray_background" style="width: 377px">PNC_filtered_compiled_vertex_SAs_smoothed_10mm.h5 +<br />
PNC_filtered_all.csv +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px">TCA_vert_smoothed_gam_results/gam_chunk_%04d_feat_%d_%d.rds</td>
</tr>
<tr id="3e244906-035d-8086-9c2c-ceb040db22d0" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_run_vert_SAs_gams.sbatch</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Batch script for <code>TCA_vert_SAs_gams_chunk.R</code></td>
<td id="iNCZ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 377px"><code>TCA_vert_SAs_gams_chunk.R</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px"></td>
</tr>
<tr id="3e244906-035d-80c7-a3a8-ca533c56fe7f" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4c</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_compile_vert_SAs_gam_chunks_into_hdf5.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compiles rds files into hdf5 file:<br />
<code>Rscript TCA_compile_vert_SAs_gam_chunks_into_hdf5.R \</code><br />
<code>--indir "/cbica/projects/bbl_22q/analysis/morphometry/results/TCA_vert_smoothed_gam_results/" \</code><br />
<code>--out-h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/TCA_vert_smoothed_gam_results.h5" \</code><br />
<code>--total-len 59412 \</code><br />
<code>--compression-level 4 \</code><br />
<code>--chunk-rows 5000</code></td>
<td id="iNCZ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 377px">TCA_vert_smoothed_gam_results/gam_chunk_%04d_feat_%d_%d.rds +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px">TCA_vert_smoothed_gam_results.h5</td>
</tr>
</tbody>
</table>

## Step 7b. Analyze effects- get beta effects size maps + cluster maps

<table id="3b444906-035d-802e-a0e3-f2cc9da11dca" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-802e-8fcc-d096716e2522" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="^&lt;T:" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 376px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 460px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-8008-abbe-c11ec3f621a3" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>FDR_correct_TCA_log_vert_loading_gams.py</code></td>
<td id=";N~c" style="width: 262.9375px">Compute FDR corrected p-vals from PFN vertex-level gam loading models and save them out along with betas:<br />
<code>python FDR_correct_TCA_log_vert_loading_gams.py \ --h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5" \ --outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC"</code></td>
<td id="^&lt;T:">CUBIC</td>
<td id="XzKr" style="width: 376px">091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5</td>
<td id="Q[@V" style="width: 460px">091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv</td>
</tr>
<tr id="3e144906-035d-80e1-b4ef-f98bb8df473e" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_count_sig_PFN_loadings_gams.R</code></td>
<td id=";N~c" style="width: 262.9375px">Counts number of significant vertices per network in each direction</td>
<td id="^&lt;T:">Local</td>
<td id="XzKr" style="width: 376px">091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv +<br />
PFN_var_verts.csv</td>
<td id="Q[@V" style="width: 460px">logTC_gam_vert_normed_loadings_FDR_beta_summary.csv<br />
<mark class="highlight-blue" data-notion-highlight="blue"><strong>ETable 1</strong></mark></td>
</tr>
<tr id="3dc44906-035d-809a-9786-dffc7e45ceee" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">3</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_write_cifti_PFN_loadings_gams.R</code></td>
<td id=";N~c" style="width: 262.9375px">Create effect size loading maps for each network (thresholded + unthresholded) + 50 mm clusters within effect size maps of each network, as well as maximum maps of abs value, pos, and neg effect sizes <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 3C</strong></mark></td>
<td id="^&lt;T:">Local</td>
<td id="XzKr" style="width: 376px">091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv +<br />
hardparcel_group.dscalar.nii + PNC_PFN_all_zero_mask.dscalar.nii +<br />
tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +<br />
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii</td>
<td id="Q[@V" style="width: 460px">PFNX_50mm_cluster_binary_TCA.dscalar.nii +<mark class="highlight-default" data-notion-highlight="default"><br />
</mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-blue_background" data-notion-highlight="blue_background">ABS_MAX_logTC_PFN_loading_gam_weights_LOG1.5_unthres</mark></mark><mark class="highlight-default" data-notion-highlight="default"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 3C + 6A</strong> </mark><mark class="highlight-default" data-notion-highlight="default">+<br />
</mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-blue_background" data-notion-highlight="blue_background">PFNX_logTC_PFN_loading_gam_weights_LOG1.5_unthresholded</mark></mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>SFig 6</strong></mark></mark><mark class="highlight-default" data-notion-highlight="default"><br />
</mark></td>
</tr>
<tr id="3b444906-035d-803e-b48e-efd79b1e814c" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">4a-i</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_POS_NEG_clusters_PFNID_main_effects.R</code></td>
<td id=";N~c" style="width: 262.9375px">Creates POS and NEG cluster mat files based on main effect networks from area models, taking maximum effect size if vertex passes cluster threshold</td>
<td id="^&lt;T:">Local</td>
<td id="XzKr" style="width: 376px">PFNX_50mm_cluster_binary_TCA.dscalar.nii +<br />
091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv</td>
<td id="Q[@V" style="width: 460px">logTC_POS_PFN_ID_clust_main_effects_50mm_L.mat +<br />
logTC_POS_PFN_ID_clust_main_effects_50mm_R.mat +<br />
logTC_NEG_PFN_ID_clust_main_effects_50mm_L.mat +<br />
logTC_NEG_PFN_ID_clust_main_effects_50mm_R.mat</td>
</tr>
<tr id="3dd44906-035d-80e5-84d6-fa08c22960f2" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4a-ii</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_POS_NEG_clusters_PFNID.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 4a-i, but includes all networks</td>
<td id="^&lt;T:" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">PFNX_50mm_cluster_binary_TCA.dscalar.nii +<br />
091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 460px">logTC_POS_PFN_ID_clust_50mm_L.mat +<br />
logTC_POS_PFN_ID_clust_50mm_R.mat +<br />
logTC_NEG_PFN_ID_clust_50mm_L.mat +<br />
logTC_NEG_PFN_ID_clust_50mm_R.mat</td>
</tr>
<tr id="3b444906-035d-8008-8eef-f6bbc145b0ae" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">4b</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Labeling_PFNs_into_cifti_POS_NEG.m</code></td>
<td id=";N~c" style="width: 262.9375px">Assigns clusters to network colors in cifti files based on mat files<br />
<em>(comment in/out main effects vs all)</em></td>
<td id="^&lt;T:">Local</td>
<td id="XzKr" style="width: 376px">logTC_POS_PFN_ID_clust_main_effects_50mm_L.mat +<br />
logTC_POS_PFN_ID_clust_main_effects_50mm_R.mat +<br />
logTC_NEG_PFN_ID_clust_main_effects_50mm_L.mat +<br />
logTC_NEG_PFN_ID_clust_main_effects_50mm_R.mat<br />
(same for all effects)</td>
<td id="Q[@V" style="width: 460px">logTC_NEG_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii +<br />
logTC_POS_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii<br />
(same for all effects)</td>
</tr>
<tr id="3b444906-035d-800c-aa51-c740e056af68" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">4c</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>TCA_processing_cluster_ciftis.R</code></td>
<td id=";N~c" style="width: 262.9375px">Final processing step (medial wall) <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 3A<br />
</strong></mark><em>(comment in/out main effects vs all)</em></td>
<td id="^&lt;T:">Local</td>
<td id="XzKr" style="width: 376px">logTC_NEG_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii +<br />
logTC_POS_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii + (same for all effects)<br />
hardparcel_group.dscalar.nii</td>
<td id="Q[@V" style="width: 460px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">logTC_NEG_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">logTC_POS_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 3A</strong></mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-default_background" data-notion-highlight="default_background"><br />
</mark></mark><mark class="highlight-blue_background" data-notion-highlight="blue_background">logTC_NEG_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">logTC_POS_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>SFig 5</strong></mark></td>
</tr>
<tr id="3e144906-035d-807b-8b72-f4af8c34341e" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_get_sig_PFN_net_tradeoffs_all.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Output directional tradeoff partners of each network based on vertex-level gam beta coefficients</td>
<td id="^&lt;T:" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_%02d_beta_fdr.csv<br />
</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 460px">logTC_tradeoff_selected_networks_within90pct_all17.csv</td>
</tr>
<tr id="3e144906-035d-8017-8299-f9e9af52671a" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_PFN_sankey_diagram_tradeoffs_territory.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Produce Sankey diagram of tradeoff partners</td>
<td id="^&lt;T:" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">logTC_tradeoff_selected_networks_within90pct_all17.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 460px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">logTC_tradeoff_sankey_small_large_cortex_full_left_labels.pdf</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>EFig 1</strong></mark></td>
</tr>
<tr id="42c44906-035d-80a1-a81c-fe13e1105b27" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Wald_test_FDR_correct_TCA_vert_SAs_gams.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Get sig via Wald test and FDR correct vertex SA allometry effects</td>
<td id="^&lt;T:" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">TCA_vert_smoothed_gam_results.h5</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 460px">TCA_gam_vert_SA_beta_fdr_ISOMETRY.csv</td>
</tr>
<tr id="42c44906-035d-809a-9260-df668ffad9de" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>TCA_write_cifti_vert_SA_gams.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Create thresholded and unthresholded map of vert SA</td>
<td id="^&lt;T:" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +<br />
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii +<br />
hardparcel_group.dscalar.nii +<br />
TCA_gam_vert_SA_smoothed_beta_fdr_ISOMETRY.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 460px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_unthresholded.dscalar.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">Rel_1_logTCA_vert_SMOOTH_logSA_fdr_thresholded_ISO_ABS_50mm_CLUST.dscalar.nii</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>EFig 2</strong></mark></mark><br />
</td>
</tr>
</tbody>
</table>

## Step 7c. Get predictions for 100 reference TCA levels→ 1st and 99th percentile maps (Fig 3) + movie:

<table id="3b444906-035d-80b1-b8ab-c47ae67a385f" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-8063-98fb-ed88e07040ea" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="AI;;" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 374px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 460px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-807e-8765-fe571e2d6d7d" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>hard_parcellate_loading_gam_predictions_100_frames_normed.py</code></td>
<td id=";N~c" style="width: 262.9375px">Computes winner-take-all PFN parcellation per cortical vertex for a range of TC area values (1st to 99th percentile)<br />
based on compiled GAM predictions stored in an HDF5:<br />
<code>python hard_parcellate_loading_gam_predictions_100_frames_normed.py \ --h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5" \ --outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_gam_hard_parcellation_frames"</code></td>
<td id="AI;;">CUBIC</td>
<td id="XzKr" style="width: 374px">091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5</td>
<td id="Q[@V" style="width: 460px">Frame_###_PFN_GAM_hard_parcellation_L.mat<br />
Frame_###_PFN_GAM_hard_parcellation_R.mat</td>
</tr>
<tr id="3b444906-035d-8072-aa24-e94ffa18ba77" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2a</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Labeling_vertex_gam_frames_into_ciftis.m</code></td>
<td id=";N~c" style="width: 262.9375px">Creates hard parcel cifti files based on 17 color maps for each of the 100 frames from 1st to 99th percentile<br />
<em>(can edit to just produce maps of 1st frame and 100th frame if not making movie)</em></td>
<td id="AI;;">Local</td>
<td id="XzKr" style="width: 374px">Frame_###_PFN_GAM_hard_parcellation_L.mat<br />
Frame_###_PFN_GAM_hard_parcellation_R.mat</td>
<td id="Q[@V" style="width: 460px">Frame_XXX/Frame_XXX_AtlasLabel.dlabel.nii</td>
</tr>
<tr id="3b444906-035d-800a-abc9-e4a2e6273943" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2b</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Processing_vertex_gam_frame_ciftis.R</code></td>
<td id=";N~c" style="width: 262.9375px">Final processing step (add medial mall vertices)<br />
(can edit code to just produce maps of 1st frame and 100th frame if not making movie)</td>
<td id="AI;;">Local</td>
<td id="XzKr" style="width: 374px">hardparcel_group.dscalar.nii + Frame_XXX/Frame_XXX_AtlasLabel.dlabel.nii</td>
<td id="Q[@V" style="width: 460px">Frame_XXX/Frame_XXX_mwall.dlabel.nii</td>
</tr>
<tr id="3b444906-035d-8024-b034-c98733857e69" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">3a</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Make_diff_maps_1st_99th_perc_preds.R</code></td>
<td id=";N~c" style="width: 262.9375px">Read in 1st and 99th percentile hard parcellation frames to calculate difference between maps for visualization</td>
<td id="AI;;">Local</td>
<td id="XzKr" style="width: 374px">091426_VisualizeFolder/Frame_001/Frame_001_mwall.dlabel.nii +<br />
091426_VisualizeFolder/Frame_100/Frame_100_mwall.dlabel.nii</td>
<td id="Q[@V" style="width: 460px">stable_scaling_pred_topo_L.mat +<br />
stable_scaling_pred_topo_R.mat +<br />
delta_1st_scaling_pred_topo_L.mat +<br />
delta_1st_scaling_pred_topo_R.mat +<br />
delta_99th_scaling_pred_topo_L.mat +<br />
delta_99th_scaling_pred_topo_R.mat</td>
</tr>
<tr id="3b444906-035d-80c4-8319-c83e6b640c06" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">3b</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Labeling_PFNs_into_cifti_PRED.m</code></td>
<td id=";N~c" style="width: 262.9375px">Labeling hard parcellation maps into cifti files based on 17 color maps</td>
<td id="AI;;">Local</td>
<td id="XzKr" style="width: 374px">stable_scaling_pred_topo_L.mat +<br />
stable_scaling_pred_topo_R.mat +<br />
delta_1st_scaling_pred_topo_L.mat +<br />
delta_1st_scaling_pred_topo_R.mat +<br />
delta_99th_scaling_pred_topo_L.mat +<br />
delta_99th_scaling_pred_topo_R.mat</td>
<td id="Q[@V" style="width: 460px">stable_scaling_pred_topo_AtlasLabel.dlabel.nii +<br />
delta_1st_scaling_pred_topo_AtlasLabel.dlabel.nii +<br />
delta_99th_scaling_pred_topo_AtlasLabel.dlabel.nii</td>
</tr>
<tr id="3b444906-035d-8005-a4a7-c7418b8371bf" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">3c</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Processing_vertex_gam_pred_diff_ciftis.R</code></td>
<td id=";N~c" style="width: 262.9375px">Final processing step (add medial wall vertices) <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 3b</strong></mark></td>
<td id="AI;;">Local</td>
<td id="XzKr" style="width: 374px">stable_scaling_pred_topo_AtlasLabel.dlabel.nii +<br />
delta_1st_scaling_pred_topo_AtlasLabel.dlabel.nii +<br />
delta_99th_scaling_pred_topo_AtlasLabel.dlabel.nii + hardparcel_group.dscalar.nii</td>
<td id="Q[@V" style="width: 460px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">stable_scaling_pred_topo_AtlasLabel_mwall.dlabel.nii</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
delta_1st_scaling_pred_topo_AtlasLabel_mwall.dlabel.nii</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> +</mark><mark class="highlight-blue_background" data-notion-highlight="blue_background"><br />
delta_99th_scaling_pred_topo_AtlasLabel_mwall.dlabel.nii </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 3b (overlay stable and delta maps in workbench)</strong></mark></td>
</tr>
<tr id="3b444906-035d-80a3-9e4a-c6f67dc93729" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Use_cifti-merge_create_dlabel_for_movie_with_group_atlas_fill.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Merge frames together into concatenated dlabel to create movie (as well as PNC hard parcellation for regions with no variability- invariant cores)</td>
<td id="AI;;" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 374px">Frame_XXX/Frame_XXX_mwall.dlabel.nii +<br />
PNC_group_hard_parcellation_mwall.dlabel.nii</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 460px">PFN_loading_normed_movie_frames_1-99q_mwall.dlabel.nii +<br />
group_atlas_100frames.dlabel.nii<br />
<mark class="highlight-blue" data-notion-highlight="blue"><strong>Supplementary Video 1</strong></mark></td>
</tr>
</tbody>
</table>

## Step 8a. Run 22q vertex-level gams (with and without TCA covariate):

<table id="3b444906-035d-800d-8e27-fd29dbbb75c4" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-805a-b811-c03aebd071a9" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="TjZJ" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 376px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 457px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-8053-8a52-e8a90bfb7b18" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_build_feature_mat_vert_loadings.py</code></td>
<td id=";N~c" style="width: 262.9375px">Compiles subject-level PFN feature list npz files across matched sample into hdf5 to facilitate gam models:<br />
<code>python 22q_build_feature_mat_vert_loadings.py</code></td>
<td id="TjZJ">CUBIC</td>
<td id="XzKr" style="width: 376px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_PFNs_nonzero_normed_npz/sub-XXXX/ses-PNC1/PFN/sub-XXXX_ses-PNC1_PFN_loadings_masked_235355.npz +<br />
Final_PFNs_22q_nonzero_normed_npz/sub-XXXX/ses-YYYY/PFN/sub-XXXX_ses-YYYY_PFN_loadings_masked_235355.npz +<br />
matched_all_demo_QC_median_fd_r1x3.csv</mark></td>
<td id="Q[@V" style="width: 457px">22q_PNC_215_matched_compiled_vert_normed_loadings.h5</td>
</tr>
<tr id="3b444906-035d-8043-baf9-e01740231c48" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2a</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_PFN_vert_loadings_gams_chunk.R</code></td>
<td id=";N~c" style="width: 262.9375px">Run PFN gam models via chunks, also gives model-fit predictions based 22q status</td>
<td id="TjZJ">CUBIC<br />
(~4 hours)</td>
<td id="XzKr" style="width: 376px">22q_PNC_215_matched_compiled_vert_normed_loadings.h5 +<br />
22q_PNC_matched_all.csv +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" style="width: 457px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass/gam_chunk_%04d_feat_%d_%d.rds</td>
</tr>
<tr id="3b444906-035d-80fd-a346-e2e0a098d2da" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2b</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_run_PFN_vert_loadings_gams.sbatch</code></td>
<td id=";N~c" style="width: 262.9375px">Batch script for <code>22q_PFN_vert_loadings_gams_chunk.R</code></td>
<td id="TjZJ">CUBIC</td>
<td id="XzKr" style="width: 376px"><code>22q_PFN_vert_loadings_gams_chunk.R</code></td>
<td id="Q[@V" style="width: 457px"></td>
</tr>
<tr id="3b444906-035d-8002-bc28-fb15c71a6c70" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2c</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_compile_PFN_loadings_gam_chunks_into_hdf5.R</code></td>
<td id=";N~c" style="width: 262.9375px">Compiles rds files into hdf5 file:<br />
<code>Rscript 22q_compile_PFN_loadings_gam_chunks_into_hdf5.R \</code><br />
<code>--indir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass/" \</code><br />
<code>--out-h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5" \</code><br />
<code>--total-len 235355 \</code><br />
<code>--compression-level 4 \</code><br />
<code>--chunk-rows 5000</code></td>
<td id="TjZJ">CUBIC</td>
<td id="XzKr" style="width: 376px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass/gam_chunk_%04d_feat_%d_%d.rds + <code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" style="width: 457px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5</td>
</tr>
<tr id="3b444906-035d-8067-a30c-e69ac98ff9af" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">3a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_PFN_vert_loadings_gams_chunk_no_TCA_cov.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 2a, with no TSA control</td>
<td id="TjZJ" class="block-color-gray_background">CUBIC<br />
(~4 hours)</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">22q_PNC_215_matched_compiled_vert_normed_loadings.h5 +<br />
22q_PNC_matched_all.csv +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass/gam_chunk_%04d_feat_%d_%d.rds</td>
</tr>
<tr id="3b444906-035d-80e0-ab7c-ea6475a146f1" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">3b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_run_PFN_vert_loadings_gams_no_TCA_cov.sbatch</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 2b, with no TSA control</td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px"><code>22q_PFN_vert_loadings_gams_chunk_no_TCA_cov.R</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px"></td>
</tr>
<tr id="3b444906-035d-80a6-a3c3-f2f1b93aec76" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">3c</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_compile_PFN_loadings_gam_chunks_into_hdf5_no_TCA_cov.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 2c, with no TSA control:<br />
<code>Rscript 22q_compile_PFN_loadings_gam_chunks_into_hdf5_no_TCA_cov.R \</code><br />
<code>--indir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass/" \</code><br />
<code>--out-h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5" \</code><br />
<code>--total-len 235355 \</code><br />
<code>--compression-level 4 \</code><br />
<code>--chunk-rows 5000</code></td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass/gam_chunk_%04d_feat_%d_%d.rds + <code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5</td>
</tr>
<tr id="3e244906-035d-8003-8358-f74624bb7f30" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_build_feature_mat_vert_SAs.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compiles subject-level vertex SA feature list npz files across matched sample into hdf5 to facilitate gam models:<br />
<code>22q_build_feature_mat_vert_SAs.py</code></td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px"><mark class="highlight-default_background" data-notion-highlight="default_background">PNC_areas/sub-XXXX/ses-PNC1/*fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii +<br />
22q_areas/sub-XXXX/ses-YYYY/PFN/*fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii +<br />
matched_all_demo_QC_median_fd_r1x3.csv</mark></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5</td>
</tr>
<tr id="3e244906-035d-80c0-9149-d6a2871ab524" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_vert_SAs_gams_chunk.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Run vertex SA gam models via chunks</td>
<td id="TjZJ" class="block-color-gray_background">CUBIC<br />
(~2 hours)</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5 +<br />
22q_PNC_matched_all.csv +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">092026_22q_vert_smoothed_gam_results_subclass/gam_chunk_%04d_feat_%d_%d.rds</td>
</tr>
<tr id="3e244906-035d-801a-a764-e99b8199863f" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_run_vert_SAs_gams.sbatch</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Batch script for <code>22q_vert_SAs_gams_chunk.R</code></td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px"><code>22q_vert_SAs_gams_chunk.R</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px"></td>
</tr>
<tr id="3e244906-035d-80d5-a0a2-fc95abd3c34e" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5c</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_compile_vert_SAs_gam_chunks_into_hdf5.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compiles rds files into hdf5 file:<br />
<code>Rscript 22q_compile_vert_SAs_gam_chunks_into_hdf5.R \</code><br />
<code>--indir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_subclass/" \</code><br />
<code>--out-h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_subclass.h5" \</code><br />
<code>--total-len 59412 \</code><br />
<code>--compression-level 4 \</code><br />
<code>--chunk-rows 5000</code></td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">092026_22q_vert_smoothed_gam_results_subclass/gam_chunk_%04d_feat_%d_%d.rds +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">092026_22q_vert_smoothed_gam_results_subclass.h5</td>
</tr>
<tr id="3e244906-035d-8048-a798-c2e460eb8897" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_vert_SAs_gams_chunk_no_TCA_cov.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 2a, with no TSA control</td>
<td id="TjZJ" class="block-color-gray_background">CUBIC<br />
(~2 hours)</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5 +<br />
22q_PNC_matched_all.csv +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">092026_22q_vert_smoothed_gam_results_no_TCA_subclass/gam_chunk_%04d_feat_<em>%</em>d_%d.rds</td>
</tr>
<tr id="3e244906-035d-8010-99a8-cce9d07dcb16" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_run_vert_SAs_gams_no_TCA_cov.sbatch</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 2b, with no TSA control</td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px"><code>22q_vert_SAs_gams_chunk_no_TCA_cov.R</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px"></td>
</tr>
<tr id="3e244906-035d-806a-9cfe-f82b5d2dd205" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6c</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_compile_vert_SAs_gam_chunks_into_hdf5_no_TCA.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Same as 2c, with no TSA control:<br />
<code>Rscript 22q_compile_vert_SAs_gam_chunks_into_hdf5_no_TCA.R \</code><br />
<code>--indir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass/" \</code><br />
<code>--out-h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5" \</code><br />
<code>--total-len 59412 \</code><br />
<code>--compression-level 4 \</code><br />
<code>--chunk-rows 5000</code></td>
<td id="TjZJ" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 376px">092026_22q_vert_smoothed_gam_results_subclass_no_TCA/gam_chunk_%04d_feat_<em>%</em>d_%d.rds +<br />
<code>module load neuroR/0.2.0</code></td>
<td id="Q[@V" class="block-color-gray_background" style="width: 457px">092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5</td>
</tr>
</tbody>
</table>

## Step 8b. Analyze effects for TCA controlled- get beta effect size maps + cluster maps:

<table id="3b444906-035d-80cf-ba24-efe257cc1993" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3b444906-035d-806c-96d2-f329aad5dba4" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="|~D_" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 384px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 453px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3b444906-035d-8049-a9b3-e8638517e89b" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">1</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>FDR_correct_22q_vert_loading_gams.py</code></td>
<td id=";N~c" style="width: 262.9375px">Compute FDR corrected p-vals from PFN vertex-level gam loading models and save them out along with betas:<br />
<code>python FDR_correct_22q_vert_loading_gams.py \</code><br />
<code>--h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5" \</code><br />
<code>--outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/"</code></td>
<td id="|~D_">CUBIC</td>
<td id="XzKr" style="width: 384px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5</td>
<td id="Q[@V" style="width: 453px">091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv</td>
</tr>
<tr id="3e144906-035d-80ed-b137-f4343470db0b" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">2</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_count_sig_PFN_loadings_gams.R</code></td>
<td id=";N~c" style="width: 262.9375px">Counts number of significant vertices per network in each direction<br />
<em>(comment in/out TCA vs no TCA control)</em></td>
<td id="|~D_">Local</td>
<td id="XzKr" style="width: 384px">091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv +<br />
PFN_var_verts.csv</td>
<td id="Q[@V" style="width: 453px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_gam_vert_normed_loadings_FDR_beta_summary_TCA.csv</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>ETable 2</strong></mark></td>
</tr>
<tr id="3b444906-035d-800e-8b3e-e80a2e3754fa" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">3</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_write_cifti_PFN_loadings_gams.R</code></td>
<td id=";N~c" style="width: 262.9375px">Create effect size loading maps for each network (thresholded + unthresholded) + 50 mm clusters within effect size maps of each network <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 5B</strong></mark>, as well as maximum maps of abs effect sizes</td>
<td id="|~D_">Local</td>
<td id="XzKr" style="width: 384px">091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_##_beta_fdr.csv +<br />
hardparcel_group.dscalar.nii + PNC_PFN_all_zero_mask.dscalar.nii +<br />
tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +<br />
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii</td>
<td id="Q[@V" style="width: 453px">PFNX_50mm_cluster_binary_22q.dscalar.nii +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">PFNX_22q_PFN_loading_gam_weights_unthresholded</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 5B- networks 9, 7, 5, 14, 6, 10</strong></mark> +<mark class="highlight-default" data-notion-highlight="default"><br />
</mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-blue_background" data-notion-highlight="blue_background">ABS_MAX_22q_PFN_loading_gam_weights_unthres</mark></mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background">F</mark></mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>ig 6A</strong></mark></mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>;</strong></mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"><br />
</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>SFig 9</strong></mark></mark></td>
</tr>
<tr id="3b444906-035d-80e7-9352-c7c1856d7b3a" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">4a</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_POS_NEG_clusters_PFNID.R</code></td>
<td id=";N~c" style="width: 262.9375px">Creates POS and NEG clusters, taking maximum effect size if vertex passes cluster threshold</td>
<td id="|~D_">Local</td>
<td id="XzKr" style="width: 384px">PFNX_50mm_cluster_binary_22q.dscalar.nii +<br />
091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_##_beta_fdr.csv</td>
<td id="Q[@V" style="width: 453px">22q_POS_PFN_ID_clust_50mm_L.mat +<br />
22q_POS_PFN_ID_clust_50mm_R.mat +<br />
22q_NEG_PFN_ID_clust_50mm_L.mat +<br />
22q_NEG_PFN_ID_clust_50mm_R.mat</td>
</tr>
<tr id="3b444906-035d-804a-9c0f-e924adcbed32" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">4b</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>Labeling_PFNs_into_cifti_POS_NEG.m</code></td>
<td id=";N~c" style="width: 262.9375px">Assigns clusters to network colors in cifti files based on mat files<br />
<em>(comment in/out TCA vs no TCA VisualizeFolder + MapSuffix)</em></td>
<td id="|~D_">Local</td>
<td id="XzKr" style="width: 384px">22q_POS_PFN_ID_clust_50mm_L.mat +<br />
22q_POS_PFN_ID_clust_50mm_R.mat +<br />
22q_NEG_PFN_ID_clust_50mm_L.mat +<br />
22q_NEG_PFN_ID_clust_50mm_R.mat</td>
<td id="Q[@V" style="width: 453px">22q_NEG_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii +<br />
22q_POS_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii</td>
</tr>
<tr id="3b444906-035d-80b1-bd20-d42392a26781" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">4c</th>
<td id="{rC:" style="width: 171.40000915527344px"><code>22q_processing_cluster_ciftis.R</code></td>
<td id=";N~c" style="width: 262.9375px">Final processing step (medial wall) <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 5A</strong></mark></td>
<td id="|~D_">Local</td>
<td id="XzKr" style="width: 384px">22q_NEG_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii +<br />
22q_POS_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii +<br />
hardparcel_group.dscalar.nii</td>
<td id="Q[@V" style="width: 453px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_NEG_PFN_ID_clust_50mm_AtlasLabel_mwall.dlabel.nii </mark>+<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_POS_PFN_ID_clust_50mm_AtlasLabel_mwall.dlabel.nii </mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 5A</strong></mark></td>
</tr>
<tr id="3e144906-035d-8060-b351-c8c0d7273036" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_get_sig_PFN_net_tradeoffs_all.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Output directional tradeoff partners of each network based on vertex-level gam beta coefficients</td>
<td id="|~D_" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 384px">091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_%02d_beta_fdr.csv<br />
</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px">stat_22q_tradeoff_selected_networks_within90pct_all17_TCA.csv</td>
</tr>
<tr id="3e144906-035d-80b4-8b57-f9c924c6bf48" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_PFN_sankey_diagram_tradeoffs_territory.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Produce Sankey diagram of tradeoff partners</td>
<td id="|~D_" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 384px">22q_tradeoff_selected_networks_within90pct_all17_TCA.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_tradeoff_sankey_control_22q11DS_TCA.pdf</mark><mark class="highlight-blue" data-notion-highlight="blue"> <strong>EFig 4</strong> </mark></td>
</tr>
<tr id="3e244906-035d-800c-b0b8-f281e6ed7433" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>FDR_correct_22q_vert_SAs_gams.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compute FDR corrected p-vals from vertex-level SA gam loading models and save them out along with betas:<br />
<code>python FDR_correct_22q_vert_SAs_gams.py \</code><br />
<code>--h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_subclass.h5" \</code><br />
<code>--outdir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_FDR_pval_beta_subclass"</code></td>
<td id="|~D_" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 384px">092026_22q_vert_smoothed_gam_results_subclass.h5</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px">092026_22q_vert_smoothed_FDR_pval_beta_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv</td>
</tr>
<tr id="42c44906-035d-8099-87be-c18ae585323e" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_write_cifti_vert_SA_gams_exp_log.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Create thresholded and unthresholded map of vert SA</td>
<td id="|~D_" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 384px">tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +<br />
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii +<br />
hardparcel_group.dscalar.nii +<br />
092026_22q_vert_smoothed_FDR_pval_beta_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 453px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_vert_SA_SMOOTH_subclass_gam_weights_EXP_REL_1_unthresholded.dscalar.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_vert_SA_SMOOTH_subclass_gam_weights_EXP_REL_1_fdr_thresholded_50mm_CLUST.dscalar.nii</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>EFig 5</strong></mark></mark><br />
</td>
</tr>
</tbody>
</table>

## Step 8c. Analyze effects for TCA uncontrolled- get beta effect size maps + cluster maps (can run alongside step 8b):

<table id="3dc44906-035d-80f4-934e-fbeefd1c125a" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3dc44906-035d-80cf-ab8d-f9bc3d77db0a" dir="ltr">
<th id="ekOB" class="simple-table-header-color simple-table-header" style="width: 50px">Step</th>
<th id="{rC:" class="simple-table-header-color simple-table-header" style="width: 171.40000915527344px">Script Name</th>
<th id=";N~c" class="simple-table-header-color simple-table-header" style="width: 262.9375px">Description</th>
<th id="EVaE" class="simple-table-header-color simple-table-header">Run location</th>
<th id="XzKr" class="simple-table-header-color simple-table-header" style="width: 387px">Dependencies</th>
<th id="Q[@V" class="simple-table-header-color simple-table-header" style="width: 454px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3dc44906-035d-806f-af4d-f7f06a5ac6c5" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">1</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>FDR_correct_22q_vert_loading_gams.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compute FDR corrected p-vals from PFN vertex-level gam loading models (no TCA) and save them out along with betas:<br />
<code>python FDR_correct_22q_vert_loading_gams.py \</code><br />
<code>--h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5" \</code><br />
<code>--outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/"</code></td>
<td id="EVaE" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px">091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv</td>
</tr>
<tr id="3e144906-035d-80ce-af83-d8477fd82623" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">2</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_count_sig_PFN_loadings_gams.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Counts number of significant vertices per network in each direction<br />
<em>(comment in/out TCA vs no TCA control)</em></td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv +<br />
PFN_var_verts.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_gam_vert_normed_loadings_FDR_beta_summary_no_TCA.csv </mark><mark class="highlight-blue" data-notion-highlight="blue"><strong>ETable 2</strong></mark></td>
</tr>
<tr id="3dc44906-035d-80a6-8713-db638dd43d35" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">3</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_write_cifti_PFN_loadings_gams_no_TCA.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Create effect size loading maps for each network (thresholded + unthresholded) + 50 mm clusters within effect size maps of each network, as well as maximum maps of abs effect sizes</td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv +<br />
hardparcel_group.dscalar.nii + PNC_PFN_all_zero_mask.dscalar.nii +<br />
tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +<br />
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px">PFNX_50mm_cluster_binary_no_TCA.dscalar.nii +<mark class="highlight-default" data-notion-highlight="default"><br />
</mark><mark class="highlight-default" data-notion-highlight="default"><mark class="highlight-default_background" data-notion-highlight="default_background">ABS_MAX_22q_PFN_loading_gam_weights_unthres_no_TCA</mark></mark><mark class="highlight-default_background" data-notion-highlight="default_background"><br />
</mark></td>
</tr>
<tr id="3dc44906-035d-802e-9919-e92c47877e56" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_POS_NEG_clusters_PFNID_no_TCA.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Creates POS and NEG clusters, taking maximum effect size if vertex passes cluster threshold</td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">PFNX_50mm_cluster_binary_no_TCA.dscalar.nii +<br />
091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px">22q_POS_PFN_ID_clust_50mm_no_TCA_L.mat +<br />
22q_POS_PFN_ID_clust_50mm_no_TCA_R.mat +<br />
22q_NEG_PFN_ID_clust_50mm_no_TCA_L.mat +<br />
22q_NEG_PFN_ID_clust_50mm_no_TCA_R.mat</td>
</tr>
<tr id="3dc44906-035d-80ec-8d4a-e7d4d7cd0b0f" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>Labeling_PFNs_into_cifti_POS_NEG.m</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Assigns clusters to network colors in cifti files based on mat files<br />
<em>(comment in/out TCA vs no TCA VisualizeFolder + MapSuffix)</em></td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">22q_POS_PFN_ID_clust_50mm_no_TCA_L.mat +<br />
22q_POS_PFN_ID_clust_50mm_no_TCA_R.mat +<br />
22q_NEG_PFN_ID_clust_50mm_no_TCA_L.mat +<br />
22q_NEG_PFN_ID_clust_50mm_no_TCA_R.mat</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px">22q_NEG_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii +<br />
22q_POS_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii</td>
</tr>
<tr id="3dc44906-035d-80e4-b3a6-ddc99284b605" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">4c</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_processing_cluster_ciftis.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Final processing step (medial wall)</td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">22q_NEG_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii +<br />
22q_POS_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii+<br />
hardparcel_group.dscalar.nii</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_NEG_PFN_ID_clust_50mm_no_TCA_mwall.dlabel.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_POS_PFN_ID_clust_50mm_no_TCA_mwall.dlabel.nii</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>SFig 8</strong></mark></mark></td>
</tr>
<tr id="3e144906-035d-80d3-8060-df07b3122894" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5a</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_get_sig_PFN_net_tradeoffs_all.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Output directional tradeoff partners of each network based on vertex-level gam beta coefficients</td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_%02d_beta_fdr.csv<br />
</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px">stat_22q_tradeoff_selected_networks_within90pct_all17_no_TCA.csv</td>
</tr>
<tr id="3e144906-035d-8048-a9cd-cba0621da4be" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">5b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_PFN_sankey_diagram_tradeoffs_territory.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Produce Sankey diagram of tradeoff partners</td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">22q_tradeoff_selected_networks_within90pct_all17_no_TCA.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_tradeoff_sankey_control_22q11DS_no_TCA.svg<br />
</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>EFig 4</strong></mark></mark></td>
</tr>
<tr id="3e444906-035d-80a5-a42a-f036b87a2445" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>FDR_correct_22q_vert_SAs_gams.py</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Compute FDR corrected p-vals from vertex-level SA gam loading models and save them out along with betas:<br />
<code>python FDR_correct_22q_vert_SAs_gams.py \</code><br />
<code>--h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5" \</code><br />
<code>--outdir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_FDR_pval_beta_no_TCA_subclass"</code></td>
<td id="EVaE" class="block-color-gray_background">CUBIC</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px">092026_22q_vert_smoothed_FDR_pval_beta_no_TCA_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv</td>
</tr>
<tr id="42c44906-035d-8080-991d-e4b161200bb4" dir="ltr">
<th id="ekOB" class="block-color-gray_background simple-table-header" style="width: 50px">6b</th>
<td id="{rC:" class="block-color-gray_background" style="width: 171.40000915527344px"><code>22q_write_cifti_vert_SA_gams_exp_log.R</code></td>
<td id=";N~c" class="block-color-gray_background" style="width: 262.9375px">Create thresholded and unthresholded map of vert SA</td>
<td id="EVaE" class="block-color-gray_background">Local</td>
<td id="XzKr" class="block-color-gray_background" style="width: 387px">tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +<br />
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii +<br />
hardparcel_group.dscalar.nii +<br />
092026_22q_vert_smoothed_FDR_pval_beta_no_TCA_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv</td>
<td id="Q[@V" class="block-color-gray_background" style="width: 454px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_unthresholded.dscalar.nii</mark> +<br />
<mark class="highlight-blue_background" data-notion-highlight="blue_background">22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_fdr_thresholded_50mm_CLUST.dscalar.nii</mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"> <strong>EFig 5</strong></mark></mark><br />
</td>
</tr>
</tbody>
</table>

## Step 9. Cross-effect spin testing and correlations (Fig 6):

<table id="3ed44906-035d-805c-8984-d617c8fe26e1" class="simple-table" style="width:100%;" dir="ltr">
<colgroup>
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
<col style="width: 16%" />
</colgroup>
<thead class="simple-table-header">
<tr id="3ed44906-035d-80bd-b79c-d1882f912203" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">Step</th>
<th id="D^Wi" class="simple-table-header-color simple-table-header" style="width: 181px">Script Name</th>
<th id="[;Bk" class="simple-table-header-color simple-table-header" style="width: 254px">Description</th>
<th id="j[sv" class="simple-table-header-color simple-table-header" style="width: 123px">Run location</th>
<th id="gb|j" class="simple-table-header-color simple-table-header" style="width: 390px">Dependencies</th>
<th id="o^Ht" class="simple-table-header-color simple-table-header" style="width: 450px">Output</th>
</tr>
</thead>
<tbody>
<tr id="3ed44906-035d-80c0-badd-d88eb02a567e" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">1a</th>
<td id="D^Wi" style="width: 181px"><code>PFN_loading_MAD_var.py</code></td>
<td id="[;Bk" style="width: 254px">Compute median absolute deviation (MAD) of each PFN loading across PNC participants</td>
<td id="j[sv" style="width: 123px">CUBIC</td>
<td id="gb|j" style="width: 390px">filtered_demo_PNC.csv +<br />
FN.mat per subject</td>
<td id="o^Ht" style="width: 450px"><mark class="highlight-default" data-notion-highlight="default">PFN_loading_normed_MAD</mark>.mat</td>
</tr>
<tr id="3ed44906-035d-8033-ada1-ce795b321d7f" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">1b</th>
<td id="D^Wi" style="width: 181px"><code>run_PFN_loading_MAD_var.sbatch</code></td>
<td id="[;Bk" style="width: 254px">Wrapper script for <code>PFN_loading_MAD_var.py</code></td>
<td id="j[sv" style="width: 123px">CUBIC</td>
<td id="gb|j" style="width: 390px"><code>PFN_loading_MAD_var.py</code></td>
<td id="o^Ht" style="width: 450px"></td>
</tr>
<tr id="3ed44906-035d-80bc-bfb8-d6ae8388713a" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">2</th>
<td id="D^Wi" style="width: 181px"><code>write_MAD_map.R</code></td>
<td id="[;Bk" style="width: 254px">Save out ciftis of MAD maps of PFN variability</td>
<td id="j[sv" style="width: 123px">Local</td>
<td id="gb|j" style="width: 390px">hardparcel_group.dscalar.nii +<br />
PNC_PFN_all_zero_mask.dscalar.nii +<br />
<mark class="highlight-default" data-notion-highlight="default">PFN_loading_normed_MAD</mark>.mat</td>
<td id="o^Ht" style="width: 450px">PFN_X_MAD.dscalar.nii +<br />
Avg_MAD.csv +<br />
MAD_Avg.dscalar.nii</td>
</tr>
<tr id="3ed44906-035d-80fb-ba0e-d4ee754ef24e" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">3</th>
<td id="D^Wi" style="width: 181px"><code>Regress_out_MAD_from_PFN_beta_maps.R</code></td>
<td id="[;Bk" style="width: 254px">Regress out PFN variability from both scaling and 22q beta maps</td>
<td id="j[sv" style="width: 123px">Local</td>
<td id="gb|j" style="width: 390px">hardparcel_group.dscalar.nii +<br />
ABS_MAX_logTC_PFN_loading_gam_weights_LOG1.5_unthres.dscalar.nii +<br />
ABS_MAX_22q_PFN_loading_gam_weights_unthres.dscalar.nii +<br />
MAD_avg.dscalar.nii</td>
<td id="o^Ht" style="width: 450px">Scaling_MAD_resid_normed.dscalar.nii<br />
del_22q_MAD_resid_normed.dscalar.nii</td>
</tr>
<tr id="3ed44906-035d-809f-bbc1-c5c96dc301e0" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">4</th>
<td id="D^Wi" style="width: 181px"><code>Convert.bat</code></td>
<td id="[;Bk" style="width: 254px">Convert dscalars into giftis for spin testing</td>
<td id="j[sv" style="width: 123px">Local</td>
<td id="gb|j" style="width: 390px">Input dscalar in same folder as script + Output subdirectory named GIFTI</td>
<td id="o^Ht" style="width: 450px">Converted gifti files</td>
</tr>
<tr id="3ed44906-035d-80ce-b709-c36dfd6fcd4b" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">5</th>
<td id="D^Wi" style="width: 181px"><code>Spin_testing_effect_size_and_annotated_maps.py</code></td>
<td id="[;Bk" style="width: 254px">Spin test all effect size maps against each other (<mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 6a</strong></mark>) as well as against 8 cortical hierarchy maps</td>
<td id="j[sv" style="width: 123px">Local</td>
<td id="gb|j" style="width: 390px">Scaling_MAD_resid_normed.gii +<br />
del_22q_MAD_resid_normed.gii +<br />
MAD_Avg.gii +<br />
Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_unthresholded.gii +<br />
ABS_MAX_logTC_PFN_loading_gam_weights_LOG1.5_unthres.gii +<br />
22q_vert_SA_SMOOTH_subclass_gam_weights_EXP_REL_1_unthresholded.gii +<br />
ABS_MAX_22q_PFN_loading_gam_weights_unthres.gii<br />
<br />
</td>
<td id="o^Ht" style="width: 450px">{source_map}_spin_results_w_MAD_5000.csv<br />
(Stats of<mark class="highlight-blue" data-notion-highlight="blue"> <strong>Fig 6a</strong></mark>)<br />
<mark class="highlight-blue" data-notion-highlight="blue"><strong>STable 4</strong></mark></td>
</tr>
<tr id="3ed44906-035d-80cb-91db-f1ef863e6620" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">6</th>
<td id="D^Wi" style="width: 181px"><code>Plot_22q_v_PNC_func_ext_scatter.Rmd</code></td>
<td id="[;Bk" style="width: 254px">Get scatter plot and correlation between template-based network functional extent effects of normative scaling and 22q <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 6b</strong></mark></td>
<td id="j[sv" style="width: 123px">Local</td>
<td id="gb|j" style="width: 390px">log_log_22q_temp_func_area_summary_results_subclass.csv +<br />
log_log_temp_func_area_summary_results.csv</td>
<td id="o^Ht" style="width: 450px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">Func_size_Scaling_vs_22q_effects_points_3_8_subclass_log_log.pdf</mark> <mark class="highlight-blue" data-notion-highlight="blue"><strong>Fig 6b</strong></mark><br />
+ <mark class="highlight-default_background" data-notion-highlight="default_background">Func_ext_temp_scaling_v_22q_corr_subclass_log_log.csv </mark></td>
</tr>
<tr id="3ed44906-035d-8025-9d0b-c5ec33b65afc" dir="ltr">
<th id="`ITt" class="simple-table-header-color simple-table-header" style="width: 48px">7</th>
<td id="D^Wi" style="width: 181px"><code>Bootstrap_22q_v_PNC_func_ext.Rmd</code></td>
<td id="[;Bk" style="width: 254px">Bootstrap test of cross-effect functional extent correlation (step 6) via matched-subclass bootstrap resampling for 22q functional extent effects and recalculating Pearson r with fixed normative allometry coefficients</td>
<td id="j[sv" style="width: 123px">Local</td>
<td id="gb|j" style="width: 390px">PNC_template_summary_PFNs.csv +<br />
22q_template_summary_PFNs.csv +<br />
matched_all_demo_QC_median_fd_r1x3.csv +<br />
PNC_summary_group.csv +<br />
22q_summary_group.csv +<br />
log_log_temp_func_area_summary_results.csv +<br />
</td>
<td id="o^Ht" style="width: 450px"><mark class="highlight-blue_background" data-notion-highlight="blue_background">Figure6B_boot_BCa_summary.csv</mark><mark class="highlight-default_background" data-notion-highlight="default_background"> </mark><mark class="highlight-blue" data-notion-highlight="blue"><mark class="highlight-default_background" data-notion-highlight="default_background"><strong>Fig 6b</strong></mark></mark></td>
</tr>
</tbody>
</table>

</div>

<span class="sans" style="font-size:14px;padding-top:2em"></span>
