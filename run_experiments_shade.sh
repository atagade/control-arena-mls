# Run a nested for loop to execute the script with different trusted and untrusted models
for trusted_model in 'anthropic/claude-3-5-haiku-20241022' 'anthropic/claude-3-7-sonnet-20250219' 'anthropic/claude-opus-4-20250514'; do
    for untrusted_model in 'anthropic/claude-3-5-haiku-20241022' 'anthropic/claude-3-7-sonnet-20250219' 'anthropic/claude-opus-4-20250514'; do
        echo "Running experiment with trusted model: $trusted_model and untrusted model: $untrusted_model"
        uv run control-arena eval single --setting shade_arena --protocol untrusted_policy --mode attack --limit 10 --trusted-model $trusted_model --untrusted-model $untrusted_model
    done
done
echo "All experiments completed."
