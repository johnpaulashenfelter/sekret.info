class Seekrit < ApplicationRecord
 self.filter_attributes += [:content]
end
