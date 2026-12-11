FROM ruby:3.3
WORKDIR /app
ENV RAILS_ENV=production BUNDLE_WITHOUT=development:test
COPY Gemfile ./
RUN bundle install
COPY . .
CMD ["sh", "-c", "ruby bin/rails db:migrate && bundle exec puma -C config/puma.rb"]
