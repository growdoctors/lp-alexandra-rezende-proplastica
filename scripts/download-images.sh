#!/bin/bash
BASE="/Users/paulo/Documents/PROGRAMAS/growdoc/lps-clientes/lp-alexandra-rezende-proplastica/public/images"
mkdir -p "$BASE/tc" "$BASE/linkbio"

download() {
  local url="$1"
  local dest="$BASE/$2"
  local code
  code=$(curl -sL -o "$dest" -w "%{http_code}" "$url")
  if [ "$code" = "200" ]; then
    echo "OK: $2"
    return 0
  fi
  # Try www fallback
  local www_url
  www_url=$(echo "$url" | sed 's|lp\.proplastica\.com|www.proplastica.com|')
  code=$(curl -sL -o "$dest" -w "%{http_code}" "$www_url")
  if [ "$code" = "200" ]; then
    echo "OK (www): $2"
    return 0
  fi
  rm -f "$dest"
  echo "FALHOU [$code]: $url"
  return 1
}

# Linkbio cards
download "https://lp.proplastica.com/wp-content/uploads/2025/09/CAPA-LINKTREELP54.webp" "linkbio/CAPA-LINKTREELP54.webp"
download "https://lp.proplastica.com/wp-content/uploads/2026/02/transplante-capilar.png.webp" "linkbio/transplante-capilar.webp"
download "https://lp.proplastica.com/wp-content/uploads/2025/09/CAPA-LINKTREESITE-OFICIAL3131.webp" "linkbio/CAPA-LINKTREESITE-OFICIAL3131.webp"
download "https://lp.proplastica.com/wp-content/uploads/2025/09/WHATSAPP_Proplastica.png.webp" "linkbio/WHATSAPP_Proplastica.webp"

# TC main assets
download "https://lp.proplastica.com/wp-content/uploads/2024/04/Group-8.png.webp" "tc/Group-8.webp"
download "https://lp.proplastica.com/wp-content/uploads/2024/04/Proplastica.svg" "tc/Proplastica.svg"
download "https://lp.proplastica.com/wp-content/uploads/2024/04/sala-de-espera-proplastica-1024x683.jpg" "tc/sala-de-espera.jpg"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/Ativo-12112-1.png" "tc/Ativo-12112-1.png"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/BG-Desktop-Proplastica3.png" "tc/BG-Desktop.png"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/BG-Mob-Proplastica3.png" "tc/BG-Mob.png"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/Calvice.jpeg.webp" "tc/Calvice.webp"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/Whisk_6f7fc3dcfdbc6ef856a482a3490ea4c3dr.jpeg.webp" "tc/pain-1.webp"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/Whisk_989707a90c9da6b90eb4b34cd9c5f764dr.jpeg.webp" "tc/pain-2.webp"
download "https://lp.proplastica.com/wp-content/uploads/2025/12/falhas-na-sobrancelha-e-barba.jpeg.webp" "tc/pain-3.webp"
download "https://lp.proplastica.com/wp-content/uploads/2026/01/antes2.png" "tc/antes.png"
download "https://lp.proplastica.com/wp-content/uploads/2026/01/depois-1.png" "tc/depois.png"

# Elementor thumbs (testimonials/gallery)
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/DSC_4868-Editar-qv1a39j16k0l5wc8y1qhveclh8oi3a73d584cjtqjk.jpg" "tc/DSC_4868.jpg"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/DSC_4870-Editar-qv1a3f62bk8b3k421469acxd1jwpdgthdx5187ldi8.jpg" "tc/DSC_4870.jpg"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/DSC_4871-Editar-qv1a3v5bjqu6kxguft2wyqw753py0bkx448adwxokg.jpg" "tc/DSC_4871.jpg"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/DSC_9462-qv1a3lqxnehbctuhyp0n9t9l7909vcjlqtpfl5bmao.jpg" "tc/DSC_9462.jpg"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/DSC_9535-qv1a3piaeqmgn9p1cqn5jsbfkshqq4yj3cbdi961ls.jpg" "tc/DSC_9535.jpg"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-1-qv1a5id2eh5maz8yo6ci7elatz8odli4fuun5wvxmo.png" "tc/hospital-1.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-2-qv1a5jawlb6wml7lior4rwcrfd41lalurzi4n6ujgg.png" "tc/hospital-2.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-3-qv1a5k8qs586y768d75rce480qzeszpl445m4gt5a8.png" "tc/hospital-3.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-4-qv1a5l6kyz9h9t4v7pkdwvvom4us0otbg8t3lqrr40.png" "tc/hospital-4.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-5-qv1a5m4f5tarlf3i27z0hdn57iq58dx1sdgl30qcxs.png" "tc/hospital-5.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-6-qv1a5n29cnc1x124wqdn1velswlig30s4i42kaoyrk.png" "tc/hospital-6.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-7-qv1a5o03jhdc8n0rr8s9md62eagvns4igmrk1knklc.png" "tc/hospital-7.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-8-qv1a5pvrx5fwvuy1g9lircozl27m36bz4w2j04ks8w.png" "tc/hospital-8.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-9-qv1a5qtm3zh77gwoas05bugg6g2zavfph0q0heje2o.png" "tc/hospital-9.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-10-qv1a5rrgatihj2vb5aerwc7wrtycikjft5dhyohzwg.png" "tc/hospital-10.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-11-qv1a5tn4ohl26askub811bqtylp2xyqwheogx8f7k0.png" "tc/hospital-11.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/image-12-qv1a5ukyvbmchwr7otmnltiajzkg5numtjbyeidtds.png" "tc/hospital-12.png"
download "https://lp.proplastica.com/wp-content/uploads/elementor/thumbs/sala-de-espera-proplastica-qv1a41q6vl36u77addxay78fastii7b1h0soqunxcw.jpg" "tc/sala-espera-thumb.jpg"

echo ""
echo "Download concluído."
