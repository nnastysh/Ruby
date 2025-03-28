class RenameLanguagesIdToLanguageIdInFormats < ActiveRecord::Migration[8.0]
  def change
    rename_column :formats, :languages_id, :language_id
  end
end

