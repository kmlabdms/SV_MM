import os, re

curr_dir = os.getcwd()

file_dir = "/stor/work/FRI-BigDataBio/rahulnanduri/Pindel/VCF_Directory/TACC_VCF"

save_dir = "/stor/work/FRI-BigDataBio/rahulnanduri/Pindel/VCF_Directory/Annotated_VCF"

files = [file for file in os.listdir(file_dir) if re.match("^.*\.vcf$", file)]

for f in files:
    os.system("mkdir -p " + save_dir + "/" + f)
    annotate_dir = (save_dir + "/" + f[0:-4] + "_annotated.vcf") 
    source_dir = file_dir + "/" + f
    os.system("java -Xmx8g -jar /stor/work/FRI-BigDataBio/raymondhong/snpEff/snpEff.jar -c /stor/work/FRI-BigDataBio/raymondhong/snpEff/snpEff.config -v -stats ex1.html GRCh37.75 " + source_dir + " > " + annotate_dir + " 2>" + f[0:-4] + "_annotation.log")
