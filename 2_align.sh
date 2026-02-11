#!/bin/bash

#SBATCH --partition=bigmem
#SBATCH --mem=200g
#SBATCH --j align_semaDoseCurve_bulk # job name
#SBATCH --array=1-36 # number of samples as range starting at 1 (i.e., for 5 participants: 1-5)
#SBATCH --time=23:00:00 # HPC will give you this amount of time to run the process. This is usually enough time
#SBATCH -n 1 # how many nodes you are asking. This is running each subject on a differnt node so 1 is enough
#SBATCH --cpus-per-task=10 # How many CPUs. This is enough cpus no need to change

# above requests resources. resouce you are using = nodes * CPUs * memory - if you go above 120 per sample you will have to wait in queue
# Outputs ----------------------------------
#SBATCH -o %x-%A-%a.out # this will give you the list of commands and there results (success/failure). If the run fails here you will get the specifics
#SBATCH -e %x-%A-%a.err # this will give you a short file with what errors were during the execution
#SBATCH --mail-user=emily.wertheimer@yale.edu # replace with your email
#SBATCH --mail-type=ALL

# ------------------------------------------
# sample id list
SAMPLE=(K-A1-A K-A2-B K-A3-C K-A4-D K-B1-D K-B2-C K-B3-B K-B4-A K-C1-C K-C2-D K-C3-A K-C4-B 2-A1-B 2-A2-C 2-A3-D 2-A4-A 2-B1-C 2-B2-D 2-B3-A 2-B4-B 2-C1-D 2-C2-B 2-C3-A 2-C4-C
 5-A1A 5-A2-B 5-A3-B 5-A4-C 5-B1-B 5-B2-A 5-B3-C 5-B4-D 5-C1-C 5-C2-D 5-C3-D 5-C4-A)

# Directory containing FASTQ files
FASTQ_DIR="/gpfs/gibbs/pi/huckins/ekw28/bulkRNAseq/sema_dose_curve_0924/data/1_catFastQs"

# this is where the magic starts - this will tell you that the code is starting
echo Starting ${SAMPLE[$SLURM_ARRAY_TASK_ID-1]}

# this is the line that runs the code
module load R/4.3.0-foss-2020b 
Rscript /gpfs/gibbs/pi/huckins/ekw28/bulkRNAseq/sema_dose_curve_0924/scripts/2_align.R ${SAMPLE[$SLURM_ARRAY_TASK_ID-1]}