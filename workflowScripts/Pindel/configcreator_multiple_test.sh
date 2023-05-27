#!/bin/bash

chmod 755 configcreator_multiple_test.sh

total_config=$(source /stor/work/FRI-BigDataBio/rahulnanduri/Pindel/configcreator.sh)
echo -e $total_config

