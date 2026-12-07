# frozen_string_literal: true

class PagesController < ApplicationController
  skip_before_action :authenticate_user!

  def home
  end

  def aikku_plann
  end

  def coopcomm
    if params[:locale] == "fr"
      @features = [
        { icon: "handyman", title: "Interventions", text: "L'adhérent émet une demande, l'équipe locale se rend sur place et enregistre l'intervention. Une fois terminée, l'adhérent la valide et donne son avis." },
        { icon: "qrcode", title: "Pointage par QR Code", text: "Pour les interventions récurrentes, générez un QR code depuis un modèle. Un scan démarre la mission, un second la termine." },
        { icon: "boxes", title: "Gestion des actifs et des absences", text: "Suivi de l'inventaire et des prêts, avec la trace de chaque utilisation. Bloque l'attribution à un agent absent." },
        { icon: "chart", title: "Maîtrise budgétaire", text: "Un tableau de bord permettant aux adhérents et managers de visualiser des indicateurs d'activité, tels que le nombre d'interventions, le temps réalisé et les agents actifs." },
        { icon: "doc", title: "CRM", text: "En un clic, un devis devient une commande, puis une facture, avec signature électronique." },
        { icon: "users", title: "Adhérents", text: "Crée et/ou suit les interventions de son périmètre, valide ou refuse une intervention terminée. Signe les cotations." },
        { icon: "user-check", title: "Agents et managers", text: "Les agents consultent leurs interventions, renseignent leur réalisation et gèrent leur pointage (si activé), tandis que les managers organisent les ressources de leurs services et suivent l'activité globale." },
        { icon: "message", title: "Messagerie instantanée", text: "La messagerie permet d'échanger avec les personnes d'un même périmètre ou service. Les contacts proposés et les conversations accessibles dépendent de vos droits." },
        { icon: "bell", title: "Notifications et alertes", text: "Selon les changements d'état, des notifications ciblées par e-mail ou WhatsApp informent automatiquement les personnes concernées, et un simple message WhatsApp permet également de déclencher une nouvelle intervention." },
      ]
    elsif params[:locale] == "en"
      @features = [
        { icon: "handyman", title: "Interventions", text: "A member submits a request, the local team visits the site and records the intervention. Once it is complete, the member validates it or shares their feedback." },
        { icon: "qrcode", title: "QR code time tracking", text: "For recurring interventions, generate a QR code from a template. One scan starts the job; a second scan ends it." },
        { icon: "boxes", title: "Asset and absence management", text: "Track inventory and loans, with a record of every use. Prevents assigning equipment to an absent agent." },
        { icon: "chart", title: "Budget management", text: "A dashboard lets members and managers view activity indicators such as the number of interventions, time spent and active agents." },
        { icon: "doc", title: "CRM", text: "With one click, a quote becomes an order and then an invoice, with electronic signature." },
        { icon: "users", title: "Members", text: "Create and/or track interventions within their scope, approve or reject completed interventions, and sign quotes." },
        { icon: "user-check", title: "Agents and managers", text: "Agents view their interventions, report on completed work and manage their time tracking (if enabled). Managers organize their teams' resources and monitor overall activity." },
        { icon: "message", title: "Instant messaging", text: "Messaging lets users communicate with people in the same scope or service. Suggested contacts and accessible conversations depend on your permissions." },
        { icon: "bell", title: "Notifications and alerts", text: "Depending on status changes, targeted email or WhatsApp notifications automatically inform the people concerned. A simple WhatsApp message can also trigger a new intervention." },
      ]
    end
  end

  def aikku_ia
  end

  def presto_facto
  end

  def services
  end

  def qui_sommes_nous
  end

  def mentions_légales
  end

  def contact
  end

  def contact_submit
    unless verify_recaptcha
      flash.now[:alert] = I18n.t("contact.recaptcha_problem")
      return render :contact, status: :unprocessable_entity
    end

    message = {
      email: params[:email],
      nom: params[:nom],
      contenu: params[:contenu],
    }
    ContactMailer.submitted(message).deliver_now
    
    # On ajoute status: :see_other pour aider Turbo
    redirect_to root_path,
    notice: I18n.t("contact.message_sent"),
    status: :see_other
  end

end

