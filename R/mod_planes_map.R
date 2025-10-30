#' @title Module carte avec emplacement des avions UI
#'
#' @param id ID du module
#' @param tr Fonction de traduction retournée par make_tr()
#'
#' @importFrom shiny NS tagList h3
#' @importFrom leaflet leafletOutput
#'
#' @returns UI demo
#' @export
#'
#' @examples
#' if(interactive()){
#' mod_planes_map_ui(id,tr)
#' }
mod_planes_map_ui <- function(id, tr) {
  ns <- NS(id)
  tagList(
    h3(tr("Mais où sont les avions ???")),
    leafletOutput("map", height = "600px")
  )
}

#' @title Module carte avec emplacement des avions server
#'
#' @param id ID du module
#'
#' @importFrom shiny moduleServer renderText
#' @importFrom leaflet renderLeaflet leaflet addTiles setView
#' @importFrom magrittr %>%
#'
#' @returns Calcul nécessaire au UI
#' @export
#'
#' @examples
#' if(interactive()){
#' mod_planes_map_server(id)
#' }
mod_planes_map_server <- function(id) {
  moduleServer(id, function(input, output, session) {

    output$map <- renderLeaflet({
      leaflet() %>%
        addTiles() %>%
        setView(lng = -71.0, lat = 52.9, zoom = 5) %>%
        htmlwidgets::onRender("function(el,x){ addAirplane(this); }") # ajoute l'avion
    })
  })
}
