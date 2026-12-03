library(targets)
library(tarchetypes)

tar_source()

list(

  # vérifier les data
  tar_target(
    name = ecoregions_list_file, 
    "data/wildfinder/wildfinder-ecoregions_list.csv",
    format = "file"
  ), 
    tar_target(
    name = ecoregions_sp_file, 
    "data/wildfinder/wildfinder-ecoregions_species.csv",
    format = "file"
  ), 
     tar_target(
    name = mammals_list_file, 
    "data/wildfinder/wildfinder-mammals_list.csv",
    format = "file"
  ), 
  
  #read.R
  tar_target(ecoregions_list_data, read_eco_list(ecoregions_list_file)), 
  tar_target(ecoregions_sp_data, read_eco_list(ecoregions_sp_file)), 
  tar_target(mammals_list_data, read_eco_list(mammals_list_file)), 

  #transform.R
  tar_target(species_data, select_species(mammals_list_data)), 
  tar_target(ecoregions_species_data, add_ecoregions(species_data, ecoregions_sp_data, ecoregions_list_data)), 
  tar_target(nb_ecoregions_data, count_ecoregions(ecoregions_species_data)),

  #plot.R
  tar_target(histo_plot, plot_counts(nb_ecoregions_data)), 
  tar_target(plot_png, save_plot("figures/histo.png" ,histo_plot))

)

