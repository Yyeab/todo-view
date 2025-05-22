class ApplicationController < ActionController::Base
  before_action :set_visit_time
  before_action :track_page_visits

  helper_method :greeting_message, :visit_info, :page_visits_info

  def set_visit_time
    session[:last_visit_time] ||= Time.current
    @last_visit_time = Time.parse(session[:last_visit_time].to_s)
    session[:last_visit_time] = Time.current
  end

  def track_page_visits
    session[:total_visits] ||= 0
    session[:total_visits] += 1

    session[:page_visits] ||= {}
    session[:page_visits][request.path] ||= 0
    session[:page_visits][request.path] += 1
  end

  def greeting_message
    hour = Time.current.hour
    case hour
    when 5..11 then "Good morning!"
    when 12..16 then "Good afternoon!"
    when 17..20 then "Good evening!"
    else "Good night!"
    end
  end

  def visit_info
    elapsed = distance_of_time_in_words_to_now(@last_visit_time)
    "Last visited: #{elapsed} ago"
  end

  def page_visits_info
    total = session[:total_visits]
    current_page = session[:page_visits][request.path]
    "Total visits: #{total}, This page: #{current_page}"
  end

  include ActionView::Helpers::DateHelper
end
