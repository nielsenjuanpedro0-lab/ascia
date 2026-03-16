{# ============================================================
   VELÂ — home.tpl MODIFICADO
   
   Cambios respecto al original:
   1. Se agregan 3 includes CRO antes de las secciones del tema
   2. Se agrega sticky CTA mobile al final
   Todo lo demás es idéntico al original.
============================================================ #}

{# Detect presence of features that remove empty placeholders #}

{% set has_main_slider = settings.slider and settings.slider is not empty %}
{% set has_mobile_slider = settings.toggle_slider_mobile and settings.slider_mobile and settings.slider_mobile is not empty %}
{% set has_video = settings.video_embed %}
{% set has_main_categories = settings.main_categories and settings.slider_categories and settings.slider_categories is not empty %}
{% set has_banners = settings.banner and settings.banner is not empty %}
{% set has_promotional_banners = settings.banner_promotional and settings.banner_promotional is not empty %}
{% set has_news_banners = settings.banner_news and settings.banner_news is not empty %}
{% set has_image_and_text_module = settings.module and settings.module is not empty %}
{% set has_brands = settings.brands and settings.brands is not empty %}
{% set has_informative_banners = settings.banner_services and (settings.banner_services_01_title or settings.banner_services_02_title or settings.banner_services_03_title or settings.banner_services_01_description or settings.banner_services_02_description or settings.banner_services_03_description) %}
{% set has_instafeed = settings.show_instafeed and store.instagram and store.hasInstagramToken() %}
{% set has_institutional_message = settings.institutional_message or settings.institutional_text %}
{% set has_welcome_message = settings.welcome_message or settings.welcome_text %}

{% set has_testimonial_01 = settings.testimonial_01_description or settings.testimonial_01_name or "testimonial_01.jpg" | has_custom_image %}
{% set has_testimonial_02 = settings.testimonial_02_description or settings.testimonial_02_name or "testimonial_02.jpg" | has_custom_image %}
{% set has_testimonial_03 = settings.testimonial_03_description or settings.testimonial_03_name or "testimonial_03.jpg" | has_custom_image %}
{% set has_testimonials = has_testimonial_01 or has_testimonial_02 or has_testimonial_03 %}

{% set show_help = not (has_main_slider or has_mobile_slider or has_video or has_main_categories or has_banners or has_promotional_banners or has_news_banners or has_image_and_text_module or has_brands or has_informative_banners or has_instafeed or has_testimonials or has_institutional_message or has_welcome_message) and not has_products %}

{% set show_component_help = params.preview %}

{% if show_help or show_component_help %}
    {% include "snipplets/svg/empty-placeholders.tpl" %}
{% endif %}

{# ══════════════════════════════════════════
   ✦ VELÂ CRO — Urgency bar + Countdown
   Va ANTES de todo el contenido
══════════════════════════════════════════ #}
{% include 'snipplets/home/home-vela-urgency.tpl' %}

{# ══════════════════════════════════════════
   ✦ VELÂ CRO — Trust signals bar
══════════════════════════════════════════ #}
{% include 'snipplets/home/home-vela-trust.tpl' %}

{% set newArray = [] %}
<div class="js-home-sections-container">
	{% for i in 1..18 %}
        {% set section = 'home_order_position_' ~ i %}
        {% set section_select = attribute(settings, section) %}

        {% if section_select not in newArray %}
            {% include 'snipplets/home/home-section-switch.tpl' %}
            {% set newArray = newArray|merge([section_select]) %}
        {% endif %}

    {% endfor %}

    {#  **** Hidden Sections ****  #}
    {% if show_component_help %}
        <div style="display:none">
            {% for section_select in ['slider', 'main_categories', 'welcome', 'institutional', 'products', 'informatives', 'categories', 'main_product', 'new', 'video', 'newsletter', 'sale', 'instafeed', 'promotional', 'news_banners', 'modules', 'brands' , 'testimonials'] %}
                {% if section_select not in newArray %}
                    {% include 'snipplets/home/home-section-switch.tpl' %}
                {% endif %}
            {% endfor %}
        </div>
    {% endif %}
</div>

{# ══════════════════════════════════════════
   ✦ VELÂ CRO — Reseñas
   Va DESPUÉS de los productos destacados
══════════════════════════════════════════ #}
{% include 'snipplets/home/home-vela-reviews.tpl' %}

{% if settings.home_promotional_popup and ("home_popup_image.jpg" | has_custom_image or settings.home_popup_title or settings.home_popup_txt or settings.home_news_box or (settings.home_popup_btn and settings.home_popup_url)) %}
	{% include 'snipplets/home/home-popup.tpl' %}
{% endif %}

{# ══════════════════════════════════════════
   ✦ VELÂ CRO — Sticky CTA mobile
   Solo visible en pantallas chicas
══════════════════════════════════════════ #}
<style>
.vela-sticky-mobile {
  display: none;
  position: fixed;
  bottom: 0; left: 0; right: 0;
  z-index: 999;
  background: #1A1410;
  padding: 12px 20px;
  box-shadow: 0 -6px 24px rgba(26,20,16,0.25);
}
.vela-sticky-mobile-inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  max-width: 600px;
  margin: 0 auto;
}
.vela-sticky-text { font-size: 12px; color: #F5F0E8; }
.vela-sticky-text strong { color: #C4956A; }
.vela-sticky-btn {
  background: #C4956A;
  color: #FEFCF9;
  padding: 11px 22px;
  font-size: 10px;
  letter-spacing: 0.2em;
  text-transform: uppercase;
  font-weight: 500;
  border-radius: 2px;
  white-space: nowrap;
  text-decoration: none;
  display: inline-block;
  flex-shrink: 0;
}
@media (max-width: 768px) {
  .vela-sticky-mobile { display: block; }
  /* Espacio para que el footer no quede tapado */
  body { padding-bottom: 64px; }
}
</style>

<div class="vela-sticky-mobile" id="vela-sticky">
  <div class="vela-sticky-mobile-inner">
    <div class="vela-sticky-text">Packs 3x1 con <strong>60% OFF</strong></div>
    <a href="/productos" class="vela-sticky-btn">Ver ofertas →</a>
  </div>
</div>

<script>
// Ocultar sticky cuando el usuario llega al footer
(function(){
  var sticky = document.getElementById('vela-sticky');
  if (!sticky) return;
  window.addEventListener('scroll', function(){
    var footer = document.querySelector('footer');
    if (!footer) return;
    var footerTop = footer.getBoundingClientRect().top;
    sticky.style.display = footerTop < window.innerHeight ? 'none' : 'block';
  }, { passive: true });
})();
</script>
