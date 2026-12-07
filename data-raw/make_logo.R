# Draws the package logo, man/figures/logo.png (hexagon, 1040 x 1200 px).
# The flower is a parametric outline with five petals,
# r(theta) = 0.42 + 0.58 |cos(5 theta / 2)|^0.6, filled with a
# centre-to-periphery colour gradient; the dashed circle is its mean radius
# and the dashed line one of its five symmetry axes.
# Run from the package root: Rscript data-raw/make_logo.R

library(grid)

families <- tryCatch(system("fc-list : family", intern = TRUE), error = function(e) character())
font <- if (any(grepl("^Inter(,|$)", families))) "Inter" else "sans"

draw_logo <- function(file = "man/figures/logo.png", width = 1040, height = 1200) {
  png(file, width = width, height = height, bg = "transparent", type = "cairo", res = 300)
  on.exit(dev.off())
  grid.newpage()
  asp <- height / width                       # keeps circles and the hexagon regular
  sx <- function(x) 0.5 + (x - 0.5) * asp

  # hexagon, pointed at top and bottom
  a <- (90 + 60 * 0:5) * pi / 180
  hr <- 0.475
  grid.polygon(sx(0.5 + hr * cos(a)), 0.5 + hr * sin(a),
               gp = gpar(fill = "#2B1B3D", col = "#F2B705", lwd = 7, linejoin = "round"))

  # flower: nested copies of the outline give a gradient that follows the petals
  cx <- 0.5; cy <- 0.575; size <- 0.265
  th <- seq(0, 2 * pi, length.out = 1441)[-1441]
  r <- 0.42 + 0.58 * abs(cos(5 * th / 2))^0.6
  px <- function(s) sx(cx + s * size * r * cos(th + pi / 2))
  py <- function(s) cy + s * size * r * sin(th + pi / 2)
  cols <- colorRampPalette(c("#6A1B7F", "#A3169B", "#D63A96", "#F07CB0", "#FFD166", "#FFB703"))(70)
  for (i in seq_along(cols)) {
    s <- 1 - (i - 1) / length(cols)
    grid.polygon(px(s), py(s), gp = gpar(fill = cols[i], col = NA))
  }
  grid.polygon(px(1), py(1), gp = gpar(fill = NA, col = "#FFFFFF", lwd = 2))

  # ring of stamens around a small disc
  b <- seq(0, 2 * pi, length.out = 11)[-11] + pi / 2
  grid.circle(sx(cx), cy, r = 0.018, gp = gpar(fill = "#E85D04", col = NA))
  grid.points(sx(cx + 0.042 * cos(b)), cy + 0.042 * sin(b), pch = 21, size = unit(1.5, "mm"),
              default.units = "npc",
              gp = gpar(fill = "#FFE8A3", col = "#E85D04", lwd = 1))

  # mean radius and one symmetry axis
  mr <- size * mean(r)
  t2 <- seq(0, 2 * pi, length.out = 361)
  grid.lines(sx(cx + mr * cos(t2)), cy + mr * sin(t2),
             gp = gpar(col = "#FFFFFF", lwd = 1.4, lty = "22", alpha = 0.85))
  grid.lines(sx(c(cx, cx)), c(cy - size * 1.1, cy + size * 1.1),
             gp = gpar(col = "#FFFFFF", lwd = 1.4, lty = "22", alpha = 0.85))

  grid.text("FlowerTrait", x = 0.5, y = 0.205,
            gp = gpar(col = "#FFFFFF", fontfamily = font, fontface = "bold", fontsize = 23))
  invisible(file)
}

dir.create("man/figures", showWarnings = FALSE, recursive = TRUE)
draw_logo()
