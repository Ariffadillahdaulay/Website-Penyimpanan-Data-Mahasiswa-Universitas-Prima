FROM ruby:3.3
WORKDIR /app
ENV RAILS_ENV=production BUNDLE_WITHOUT=development:test PORT=8080
COPY Gemfile ./
RUN bundle install
COPY . .
EXPOSE 8080
CMD ["sh", "-c", "ruby bin/rails db:migrate && bundle exec puma -C config/puma.rb"]
