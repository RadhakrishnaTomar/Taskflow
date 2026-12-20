module ApplicationHelper
  def nav_link_class(path)
    base = "nav-link d-flex align-items-center gap-2 rounded px-3 py-2"
    current_page?(path) ? "#{base} active bg-primary text-white" : "#{base} text-dark"
  end

  def flash_alert_class(type)
    case type.to_s
    when "notice", "success" then "alert-success"
    when "alert", "error"    then "alert-danger"
    else "alert-info"
    end
  end
end