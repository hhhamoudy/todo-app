module ApplicationHelper
    def time_based_greeting
      current_hour = Time.current.hour

      case current_hour
      when 6..11
        "Good Morning!"
      when 12..17
        "Good Afternoon!"
      when 18..20
        "Good Evening!"
      else # 9 PM to 4 AM
        "Good Night!"
      end
    end
end
