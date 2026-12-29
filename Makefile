# Titanic (Topo Soft, 1988, MSX, cinta) - desensamblado
#
# Una cinta de dos caras, y en cada una un programa: la cueva y el barco. Cada cara: la presentacion, el cargador (en tres trozos), el buscador de RAM, los datos (tres bloques seguidos) y
# el programa. La presentacion, el buscador de RAM y uno de los trozos del cargador son iguales en las dos. Cada listado va en las direcciones donde se ejecuta.
#
# El orden: sacar los bloques -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar las dos caras y comprobar
# que salen byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hacen falta en la raiz titanic_a.tsx y titanic_b.tsx.

SHA_a = 8860cd5599ab918f9bc22e1a0487f13c96e8fde44deba72a0532a62ae7b01150
SHA_b = b072b37142e5e0a6d72b56c49260fd0595d21a1c3f4e795fa3b0da5f5a45fcd3
CARAS = titanic_a.tsx titanic_b.tsx
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = topo cargador_1 lector_1 cargador_2 lector_2 paginas ranuras datos_1 juego_1 datos_2 juego_2
ANOTADOS = $(filter-out topo,$(MODS))
ORG_topo = 0x9470
TAM_topo = 0x109E
TIT_topo = TITANIC - MSX (Topo Soft) - la presentacion de Topo Soft
ORG_cargador_1 = 0xDDA0
TAM_cargador_1 = 0x001A
TIT_cargador_1 = TITANIC - MSX (Topo Soft) - el arranque del cargador, cara A
ORG_lector_1 = 0xFA00
TAM_lector_1 = 0x00F2
TIT_lector_1 = TITANIC - MSX (Topo Soft) - el que lee los cuatro bloques, cara A
ORG_cargador_2 = 0xDDA0
TAM_cargador_2 = 0x001A
TIT_cargador_2 = TITANIC - MSX (Topo Soft) - el arranque del cargador, cara B
ORG_lector_2 = 0xFDE8
TAM_lector_2 = 0x00F2
TIT_lector_2 = TITANIC - MSX (Topo Soft) - el que lee los cuatro bloques, cara B
ORG_paginas = 0xDEAC
TAM_paginas = 0x0046
TIT_paginas = TITANIC - MSX (Topo Soft) - el que pone la RAM en cada pagina
ORG_ranuras = 0xC350
TAM_ranuras = 0x00FD
TIT_ranuras = TITANIC - MSX (Topo Soft) - el que busca la RAM
ORG_datos_1 = 0x61A8
TAM_datos_1 = 0x657B
TIT_datos_1 = TITANIC - MSX (Topo Soft) - la cueva: letras, piezas, mapa, marco y figuras
ORG_juego_1 = 0xCD42
TAM_juego_1 = 0x2BE6
TIT_juego_1 = TITANIC - MSX (Topo Soft) - la cueva: el programa de la cara A
ORG_datos_2 = 0x639C
TAM_datos_2 = 0x68B8
TIT_datos_2 = TITANIC - MSX (Topo Soft) - el barco: letras, piezas, mapa, marco y figuras
ORG_juego_2 = 0xCD42
TAM_juego_2 = 0x2ECA
TIT_juego_2 = TITANIC - MSX (Topo Soft) - el barco: el programa de la cara B

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos

all: listado verify sanity

$(CARAS):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Titanic (Topo Soft, 1988; la edicion de Kixx, en ingles) para MSX, en cinta (.tsx), una por cara."
	@echo "     sha256 de la cara A: $(SHA_a)"
	@echo "     sha256 de la cara B: $(SHA_b)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(CARAS) tools/monta_cinta.py tools/tsx_parse.py
	@echo "$(SHA_a)  titanic_a.tsx" | shasum -a 256 -c -
	@echo "$(SHA_b)  titanic_b.tsx" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta_a $(W)/cinta_b
	@$(PY) tools/tsx_parse.py titanic_a.tsx $(W)/cinta_a > $(W)/cinta_a/bloques.txt
	@$(PY) tools/tsx_parse.py titanic_b.tsx $(W)/cinta_b > $(W)/cinta_b/bloques.txt
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt $(SRC)/valores_*.json) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/contexto.py tools/valores.py
	$(PY) tools/anota.py
	@touch $@

$(ANOTADOS:%=$(SRC)/%.notes): $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes tools/msx.sym $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos caras, montadas con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio


JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
