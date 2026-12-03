library(targets)
library(tarchetypes)

targets::tar_source()

list(

  # vérifier les data
  targets::tar_target(
    name = ecoregions_list_file, 
    "data/wildfinder/wildfinder-ecoregions_list.csv",
    format = "file"
  ), 
    targets::tar_target(
    name = ecoregions_sp_file, 
    "data/wildfinder/wildfinder-ecoregions_species.csv",
    format = "file"
  ), 
     targets::tar_target(
    name = mammals_list_file, 
    "data/wildfinder/wildfinder-mammals_list.csv",
    format = "file"
  ), 
  
  #read.R
  targets::tar_target(ecoregions_list_data, read_eco_list(ecoregions_list_file)), 
  targets::tar_target(ecoregions_sp_data, read_eco_list(ecoregions_sp_file)), 
  targets::tar_target(mammals_list_data, read_eco_list(mammals_list_file)), 

  #transform.R
  targets::tar_target(species_data, select_species(mammals_list_data)), 
  targets::tar_target(ecoregions_species_data, add_ecoregions(species_data, ecoregions_sp_data, ecoregions_list_data)), 
  targets::tar_target(nb_ecoregions_data, count_ecoregions(ecoregions_species_data)),

  #plot.R
  targets::tar_target(histo_plot, plot_counts(nb_ecoregions_data)), 
  targets::tar_target(plot_png, save_plot("figures/histo.png" ,histo_plot))

)

