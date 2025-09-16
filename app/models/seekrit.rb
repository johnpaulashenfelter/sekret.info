class Seekrit < ApplicationRecord
	belongs_to :user
	self.filter_attributes += [:content]
	encrypts :content
end
