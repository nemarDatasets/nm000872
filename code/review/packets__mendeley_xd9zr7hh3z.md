# Review packet: mendeley_xd9zr7hh3z

- cid: mendeley:xd9zr7hh3z | family: artinis | census format: artinis; generic:txt | device: Artinis | licence: CC-BY-4.0 | census hours unknown | census participants unknown
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/mendeley_xd9zr7hh3z/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/026490a27f/scripts/fnirs_bids (commit 026490a27f)
- dataset config: none (template defaults)

## Gate report
```json
{
 "id": "mendeley_xd9zr7hh3z",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 988,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 680,
   "warning:JSON_KEY_RECOMMENDED": 307,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 34,
  "ok": 34,
  "data_exact": 34,
  "n_times_ok": 34,
  "time_equal": 34,
  "mne_ok": 34
 },
 "events": {
  "expected": 272,
  "tsv": 272,
  "src_stim_rows": 273,
  "duplicate_rows": 1,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0,
  "onsets_beyond_recording": 0,
  "onset_unparsable": 0
 },
 "warnings": [
  "task label unknown"
 ],
 "privacy": {
  "n_files": 211,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 3
 },
 "files": 211,
 "bytes": 328833574,
 "subjects": 34,
 "hours": 10.201,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 34, 'duplicates_by_fingerprint': 0}; selected 34; ok 34; fail 0; subjects 34 (census measured unknown); hours 10.201; subject rules {'auto:stem': 34}
- errors: 0
- first and last recordings (of 34):
  - {"bids": "sub-p001/nirs/sub-p001_task-unknown_nirs.snirf", "n_times_src": 11660, "n_times_out": 11660, "n_ch_src": 92, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "reader_stim", "fs": 10.0, "duration_s": 1166.0, "pos_dim": 0, "mne_ok": true, "notes": ["20934 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 1 of 11660 samples have every measured pair missing", "Artinis oxy4 (Oxysoft version 3.2.27); raw light intensity per receiver/laser pair; wavelength = nominal of the laser group (measured per-laser values [750.0, 751.0, 752.0, 760.0, 842.0, 846.0, 847.0, 848.0, 850.0, 851.0] nm)"], "types": {"NIRSCWAMPLITUDE": 92}}
  - {"bids": "sub-p002/nirs/sub-p002_task-unknown_nirs.snirf", "n_times_src": 12164, "n_times_out": 12164, "n_ch_src": 92, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "reader_stim", "fs": 10.0, "duration_s": 1216.4, "pos_dim": 0, "mne_ok": true, "notes": ["185002 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 74 of 12164 samples have every measured pair missing", "Artinis oxy4 (Oxysoft version 3.2.27); raw light intensity per receiver/laser pair; wavelength = nominal of the laser group (measured per-laser values [750.0, 751.0, 752.0, 760.0, 842.0, 846.0, 847.0, 848.0, 850.0, 851.0] nm)"], "types": {"NIRSCWAMPLITUDE": 92}}
  - {"bids": "sub-p003/nirs/sub-p003_task-unknown_nirs.snirf", "n_times_src": 12665, "n_times_out": 12665, "n_ch_src": 92, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "reader_stim", "fs": 10.0, "duration_s": 1266.5, "pos_dim": 0, "mne_ok": true, "notes": ["75026 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 1 of 12665 samples have every measured pair missing", "Artinis oxy4 (Oxysoft version 3.2.27); raw light intensity per receiver/laser pair; wavelength = nominal of the laser group (measured per-laser values [750.0, 751.0, 752.0, 760.0, 842.0, 846.0, 847.0, 848.0, 850.0, 851.0] nm)"], "types": {"NIRSCWAMPLITUDE": 92}}
  - {"bids": "sub-p033/nirs/sub-p033_task-unknown_nirs.snirf", "n_times_src": 6587, "n_times_out": 6587, "n_ch_src": 92, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "reader_stim", "fs": 10.0, "duration_s": 658.7, "pos_dim": 0, "mne_ok": true, "notes": ["934 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 0 of 6587 samples have every measured pair missing", "Artinis oxy4 (Oxysoft version 3.2.27); raw light intensity per receiver/laser pair; wavelength = nominal of the laser group (measured per-laser values [750.0, 751.0, 752.0, 760.0, 842.0, 846.0, 847.0, 848.0, 850.0, 851.0] nm)"], "types": {"NIRSCWAMPLITUDE": 92}}
  - {"bids": "sub-p034/nirs/sub-p034_task-unknown_nirs.snirf", "n_times_src": 5083, "n_times_out": 5083, "n_ch_src": 92, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "reader_stim", "fs": 10.0, "duration_s": 508.3, "pos_dim": 0, "mne_ok": true, "notes": ["10682 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 1 of 5083 samples have every measured pair missing", "Artinis oxy4 (Oxysoft version 3.2.27); raw light intensity per receiver/laser pair; wavelength = nominal of the laser group (measured per-laser values [750.0, 751.0, 752.0, 760.0, 842.0, 846.0, 847.0, 848.0, 850.0, 851.0] nm)"], "types": {"NIRSCWAMPLITUDE": 92}}
- aggregates over recordings: {'data_exact': 34, 'time_equal': 34, 'mne_ok': 34, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 34, 'events_from_reader_stim': 34}

## Tree (top level + first subject; tree total 211 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-p001
- sub-p002
- sub-p003
- sub-p004
- sub-p005
- sub-p006
- sub-p007
- sub-p008
- sub-p009
- sub-p010
- sub-p011
- sub-p012
- sub-p013
- sub-p014
- sub-p015
- sub-p016
- sub-p017
- sub-p018
- sub-p019
- sub-p020

## dataset_description.json
```
{
  "Name": "Carry-over effects of inter-brain synchronization in interacting dyads (Shamay-Tsoory et al. 2024)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Markus, Andrey"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/xd9zr7hh3z",
    "https://data.mendeley.com/datasets/xd9zr7hh3z",
    "https://doi.org/10.1016/j.isci.2024.108796"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "026490a27f",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17632/xd9zr7hh3z",
      "URL": "https://data.mendeley.com/datasets/xd9zr7hh3z"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1016/j.isci.2024.108796)."
}

```
## participants.tsv
```
participant_id
sub-p001
sub-p002
sub-p003
sub-p004
sub-p005
sub-p006
sub-p007
sub-p008
sub-p009
sub-p010
sub-p011
sub-p012
sub-p013
sub-p014
sub-p015
sub-p016
sub-p017
sub-p018
sub-p019
sub-p020
sub-p021
sub-p022
sub-p023
sub-p024
sub-p025
sub-p026
sub-p027
sub-p028
sub-p029
sub-p030
sub-p031
sub-p032
sub-p033
sub-p034

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Carry over effects of synchronization (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Behavioral and fNIRS datasets, published in the paper "Post-interaction neuroplasticity of inter-brain networks underlies the development of social

## Source

- Repository: mendeley (mendeley:xd9zr7hh3z)
- Dataset DOI: https://doi.org/10.17632/xd9zr7hh3z
- URL: https://data.mendeley.com/datasets/xd9zr7hh3z
- Creators (repository metadata): Markus, Andrey
- Publication year: 2023
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1016/j.isci.2024.108796 (Post-interaction neuroplasticity of inter-brain networks underlies the development of social relationship) [dataset config (reviewed)]

## Contents of this copy

- Recordings converted: 34 of 34 selected (table files in the release); subjects: 34; total duration: 10.201 h.
- fNIRS recording files found by the census, by format: {'table': 34}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'m': 66, 'png': 11, 'xlsx': 7, 'mat': 2, 'html': 2, 'bnm': 2, 'oxy4': 1, 'r': 1, 'csv': 1, 'dat': 1, ' 101__04-jun-2019': 1, ' 101__05-jun-2019': 1, ' 101__29-may-2019': 1, ' 102__04-jun-2019': 1, ' 102__05-jun-2019': 1, ' 102__29-may-2019': 1}. They stay available from the source repository.
- Not converted: Razer behavioral zips, R analysis scripts, WTC analysis outputs.
- Tasks (BIDS task labels): unknown.
- Device (census): Artinis.
- Signal type (census): raw (Artinis OxySoft .oxy).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 3116}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 34 converted subjects. Only participant_id is given as a column; see the notes below for what the release states about the participants.
- Each participant_id is one dyad recording file: the release stores both members of a couple in one oxy4 file (device 1 and device 2, Artinis Brite23 each; paper doi:10.1016/j.isci.2024.108796). Channels of the two devices are in the same recording; the release names no per-member codes, so dyad members are not split into separate BIDS participants.

## Conversion

- signal tables were written to SNIRF 1.1. Raw light-intensity columns became CW amplitude channels (SNIRF dataType 1, one channel per source-detector pair and wavelength); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a). Event codes from the marker (or Task) column became stim groups.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 34 of 34 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: 1 receiver/laser pair(s) hold one constant value over all 9005 samples (not measured; OxySoft wrote no fill value) and are not written; 10682 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 1 of 5083 samples have every measured pair missing; 125725 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 0 of 7287 samples have every measured pair missing; 1335 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 0 of 8806 samples have every measured pair missing; 142724 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 0 of 24423 samples have every measured pair missing; 15870 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 0 of 9005 samples have every measured pair missing; 185002 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 74 of 12164 samples have every measured pair missing; 18736 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 0 of 12088 samples have every measured pair missing; 1992 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 1 of 7627 samples have every measured pair missing; 2 receiver/laser pair(s) hold one constant value over all 10714 samples (not measured; OxySoft wrote no fill value) and are not written; 2 receiver/laser pair(s) hold one constant value over all 6052 samples (not measured; OxySoft wrote no fill value) and are not written; 2 receiver/laser value(s) whose partner laser of the same source is not measured are left out (a channel needs both wavelengths); 20934 sample value(s) of measured receiver/laser pairs hold the OxySoft no-data value 19265 and are written as NaN (missing); 1 of 11660 samples have every measured pair missing; 216 receiver/laser pair(s) hold one constant value over all 11078 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 11564 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 14525 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 14750 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 19415 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 6906 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 7287 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one constant value over all 7474 samples (not measured; OxySoft wrote no fill value) and are not written; 216 receiver/laser pair(s) hold one consta
```
## sample sub-p001/nirs/sub-p001_task-unknown_nirs.json
```
{
  "TaskName": "unknown",
  "SamplingFrequency": 10.0,
  "NIRSChannelCount": 92,
  "NIRSSourceOptodeCount": 22,
  "NIRSDetectorOptodeCount": 14,
  "RecordingDuration": 1166.0,
  "RecordingType": "continuous",
  "Manufacturer": "Artinis Medical Systems",
  "FactsProvenance": {
    "wavelengths": {
      "Value": [
        760.0,
        850.0
      ],
      "Confidence": "paper",
      "Source": "https://www.ebi.ac.uk/europepmc/webservices/rest/PMC10825012/fullTextXML (STAR Methods > fNIRS data acquisition)",
      "Quote": "Each channel was configured to operate at wavelengths of 760 and 850 nm",
      "Note": "file laser tables (stated) give measured values [750.0, 751.0, 752.0, 760.0, 842.0, 846.0, 847.0, 848.0, 850.0, 851.0]; each maps within 10 nm to 760/850. Set as reader_kw nominal_wavelengths_nm so all files share one nominal pair (reader default would give 756/850)"
    },
    "sampling_frequency": {
      "Value": 10.0,
      "Confidence": "stated",
      "Source": "every .oxy4 header <SampleRate>",
      "Quote": "SampleRate 10",
      "Note": "paper agrees: \"at a rate of 10 samples/second\" (PMC10825012)"
    },
    "device": {
      "Value": "Artinis Brite23 (two devices per file, one per dyad member)",
      "Confidence": "paper",
      "Source": "https://www.ebi.ac.uk/europepmc/webservices/rest/PMC10825012/fullTextXML",
      "Quote": "Each participant was fitted with a Brite23 fNIRS system from Artinis Medical Systems",
      "Note": "files: 2 <Device> entrie
```
## sample sub-p001/nirs/sub-p001_task-unknown_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 760	NIRSCWAMPLITUDE	S1	D1	760.0	n/a	good
S1_D1 850	NIRSCWAMPLITUDE	S1	D1	850.0	n/a	good
S2_D1 760	NIRSCWAMPLITUDE	S2	D1	760.0	n/a	good
S2_D1 850	NIRSCWAMPLITUDE	S2	D1	850.0	n/a	good
S3_D1 760	NIRSCWAMPLITUDE	S3	D1	760.0	n/a	good
S3_D1 850	NIRSCWAMPLITUDE	S3	D1	850.0	n/a	good
S4_D1 760	NIRSCWAMPLITUDE	S4	D1	760.0	n/a	good
S4_D1 850	NIRSCWAMPLITUDE	S4	D1	850.0	n/a	good
S3_D2 760	NIRSCWAMPLITUDE	S3	D2	760.0	n/a	good
S3_D2 850	NIRSCWAMPLITUDE	S3	D2	850.0	n/a	good
S4_D2 760	NIRSCWAMPLITUDE	S4	D2	760.0	n/a	good
S4_D2 850	NIRSCWAMPLITUDE	S4	D2	850.0	n/a	good
S5_D2 760	NIRSCWAMPLITUDE	S5	D2	760.0	n/a	good
S5_D2 850	NIRSCWAMPLITUDE	S5	D2	850.0	n/a	good
S4_D3 760	NIRSCWAMPLITUDE	S4	D3	760.0	n/a	good
S4_D3 850	NIRSCWAMPLITUDE	S4	D3	850.0	n/a	good
S5_D3 760	NIRSCWAMPLITUDE	S5	D3	760.0	n/a	good
S5_D3 850	NIRSCWAMPLITUDE	S5	D3	850.0	n/a	good
S6_D3 760	NIRSCWAMPLITUDE	S6	D3	760.0	n/a	good
S6_D3 850	NIRSCWAMPLITUDE	S6	D3	850.0	n/a	good
S5_D4 760	NIRSCWAMPLITUDE	S5	D4	760.0	n/a	good
S5_D4 850	NIRSCWAMPLITUDE	S5	D4	850.0	n/a	good
S6_D4 760	NIRSCWAMPLITUDE	S6	D4	760.0	n/a	good
S6_D4 850	NIRSCWAMPLITUDE	S6	D4	850.0	n/a	good
S7_D4 760	NIRSCWAMPLITUDE	S7	D4	760.0	n/a	good
S7_D4 850	NIRSCWAMPLITUDE	S7	D4	850.0	n/a	good
S6_D5 760	NIRSCWAMPLITUDE	S6	D5	760.0	n/a	good
S6_D5 850	NIRSCWAMPLITUDE	S6	D5	850.0	n/a	good
S7_D5 760	NIRSCWAMPLITUDE	S7	D5	760.0	n/a	good
S7_D5 850	NIRSCWAMPLITUDE	S7	D5	850.0	n/a	good
S8_D5 760	NIRSCWAMPLITUDE	S8	D5	
```
## sample sub-p001/nirs/sub-p001_task-unknown_events.tsv
```
onset	duration	trial_type	value
485.5	n/a	X	1.0
531.1	n/a	O	1.0
589.8	n/a	Y	1.0
693.6	n/a	O	1.0
835.0	n/a	Z	1.0
940.2	n/a	O	1.0
1076.0	n/a	X	1.0
1129.6	n/a	O	1.0

```
## sample sub-p001/nirs/sub-p001_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
S9	source	n/a	n/a	n/a	n/a	n/a	n/a
S10	source	n/a	n/a	n/a	n/a	n/a	n/a
S11	source	n/a	n/a	n/a	n/a	n/a	n/a
S12	source	n/a	n/a	n/a	n/a	n/a	n/a
S13	source	n/a	n/a	n/a	n/a	n/a	n/a
S14	source	n/a	n/a	n/a	n/a	n/a	n/a
S15	source	n/a	n/a	n/a	n/a	n/a	n/a
S16	source	n/a	n/a	n/a	n/a	n/a	n/a
S17	source	n/a	n/a	n/a	n/a	n/a	n/a
S18	source	n/a	n/a	n/a	n/a	n/a	n/a
S19	source	n/a	n/a	n/a	n/a	n/a	n/a
S20	source	n/a	n/a	n/a	n/a	n/a	n/a
S21	source	n/a	n/a	n/a	n/a	n/a	n/a
S22	source	n/a	n/a	n/a	n/a	n/a	n/a
D1	detector	n/a	n/a	n/a	n/a	n/a	n/a
D2	detector	n/a	n/a	n/a	n/a	n/a	n/a
D3	detector	n/a	n/a	n/a	n/a	n/a	n/a
D4	detector	n/a	n/a	n/a	n/a	n/a	n/a
D5	detector	n/a	n/a	n/a	n/a	n/a	n/a
D6	detector	n/a	n/a	n/a	n/a	n/a	n/a
D7	detector	n/a	n/a	n/a	n/a	n/a	n/a
D8	detector	n/a	n/a	n/a	n/a	n/a	n/a
D9	detector	n/a	n/a	n/a	n/a	n/a	n/a
D10	detector	n/a	n/a	n/a	n/a	n/a	n/a
D11	detector	n/a	n/a	n/a	n/a	n/a	n/a
D12	detector	n/a	n/a	n/a	n/a	n/a	n/a
D13	detector	n/a	n/a	n/a	n/a	n/a	n/a
D14	detector	n/a	n/a	n/a	n/a	n/a	n/a

```
## sample sub-p001/nirs/sub-p001_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
