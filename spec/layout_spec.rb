require 'spec_helper'

RSpec.describe 'layout' do
  let(:page) { Nokogiri::HTML(file_at('/')) }

  it 'has correctly configured system-status meta tag' do
    meta = page.at_css('meta[name="system-status"]')
    expect(meta[:content]).to eq('Login.gov site up and running')
  end

  it 'shows the official government banner only when official_banner_enabled is on' do
    banner = page.at_css('.usa-banner')
    if SITE_CONFIG['official_banner_enabled']
      expect(banner).not_to be_nil
    else
      expect(banner).to be_nil
    end
  end
end
