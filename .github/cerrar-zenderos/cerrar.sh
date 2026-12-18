#!/usr/bin/env bash
# Retira la guía y el registro de la Cabaña Zenderos (fin del contrato: 4 ene 2027, 12:00 PM hora de Colombia).
# Reemplaza las dos páginas por el aviso de cierre, borra las fotos de la cabaña y se borra a sí mismo.
set -euo pipefail
CIERRE="2027-01-04T17:00:00Z"   # 12:00 PM en Colombia (UTC-5)
if [ "${FORZAR:-0}" != "1" ] && [ "$(date -u +%s)" -lt "$(date -u -d "$CIERRE" +%s)" ]; then
  echo "Todavía no es la fecha de cierre ($CIERRE). No se cambia nada."
  exit 0
fi
cp .github/cerrar-zenderos/cerrada.html zenderos/index.html
cp .github/cerrar-zenderos/cerrada.html zenderos/registro/index.html
git rm -q --ignore-unmatch assets/zenderos-entrada.jpg assets/zenderos-logo.png
git rm -q -r .github/cerrar-zenderos .github/workflows/cerrar-zenderos.yml
git add zenderos
git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
  commit -q -m "Zenderos: se retira la guía y el registro (fin del manejo de la cabaña, 4 ene 2027)"
echo "Listo: guía de Zenderos retirada."
