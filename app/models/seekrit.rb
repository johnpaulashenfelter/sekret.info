class Seekrit < ApplicationRecord
 self.filter_attributes += [:content]
 encrypts :content
end
