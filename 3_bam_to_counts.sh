#!/bin/bash

#SBATCH --partition=bigmem
#SBATCH --mem=200g
#SBATCH --j bam_to_counts # job name
#SBATCH --array=1-36 # n samples as range starting at 1 (i.e., for 5 samples: 1-5)
#SBATCH --time=23:00:00 # HPC will give you this amount of time to run the process. This is usually enough time
#SBATCH -n 1 # how many nodes you are asking. This is running each subject on a different node so 1 is enough
#SBATCH --cpus-per-task=10 # How many CPUs. This is enough cpus no need to change

# resouce you are using are nodes * CPUs * memory - if you go above 120 per sample you will have to wait a lot of time to get an opening

# Outputs ----------------------------------
#SBATCH -o %x-%A-%a.out # this will give you the list of commands and there results (success/failure). If the run fails here you will get the spesifcs
#SBATCH -e %x-%A-%a.err # this will give you a short file with what errors were during the execution
#SBATCH --mail-user=emily.wertheimer@yale.edu # replace with your email
#SBATCH --mail-type=ALL

# ------------------------------------------
# put sample IDs here: 
sample_id=(2-A1-B.BAM  2-A4-A.BAM  2-B3-A.BAM  2-C2-B.BAM  5-A1A.BAM   5-A4-C.BAM  5-B3-C.BAM  5-C2-D.BAM  K-A1-A.BAM  K-A4-D.BAM  K-B3-B.BAM  K-C2-D.BAM
2-A2-C.BAM  2-B1-C.BAM  2-B4-B.BAM  2-C3-A.BAM  5-A2-B.BAM  5-B1-B.BAM  5-B4-D.BAM  5-C3-D.BAM  K-A2-B.BAM  K-B1-D.BAM  K-B4-A.BAM  K-C3-A.BAM
2-A3-D.BAM  2-B2-D.BAM  2-C1-D.BAM  2-C4-C.BAM  5-A3-B.BAM  5-B2-A.BAM  5-C1-C.BAM  5-C4-A.BAM  K-A3-C.BAM  K-B2-C.BAM  K-C1-C.BAM  K-C4-B.BAM)

# Directory containing BAM files
BAM_DIR="/gpfs/gibbs/pi/huckins/ekw28/bulkRNAseq/sema_dose_curve_0924/data/2_alignedFastQs/BAMs"

# this is where the magic starts
echo Starting ${sample_id[$SLURM_ARRAY_TASK_ID-1]}

# this is the line that runs the code. 
module load R/4.3.0-foss-2020b 
Rscript /gpfs/gibbs/pi/huckins/ekw28/bulkRNAseq/sema_dose_curve_0924/scripts/3_bam_to_counts.R ${sample_id[$SLURM_ARRAY_TASK_ID-1]}